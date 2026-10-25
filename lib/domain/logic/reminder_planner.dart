import '../models/enums.dart';
import '../models/part.dart';
import '../models/service_item.dart';
import '../models/user.dart';
import '../models/vehicle.dart';
import 'due_estimate.dart';
import 'parts_logic.dart';
import 'service_status.dart';

enum ReminderKind { dueSoon, overdue }

/// A notification to send, now or at [when].
class PlannedReminder {
  const PlannedReminder({
    required this.key,
    required this.item,
    required this.vehicle,
    required this.kind,
    required this.when,
    required this.current,
    required this.status,
    required this.parts,
    this.basis,
  });

  /// Identifies this reminder for this round of the item: it changes when the
  /// item is logged as done, so each round notifies afresh.
  final String key;
  final ServiceItem item;
  final Vehicle vehicle;
  final ReminderKind kind;

  /// Local time. At or before the planning time means "send now".
  final DateTime when;

  /// True when the item is already in this state, so [status] is exact.
  /// False for a projected reminder, which describes the threshold crossed.
  final bool current;
  final ItemStatus status;
  final PartsAvailability parts;

  /// Which interval triggers a projected reminder.
  final DueBasis? basis;
}

/// Hour of day (local) that date-based reminders arrive.
const reminderHour = 9;

/// Moves [t] out of the quiet window to when it ends. Quiet hours are minutes
/// since midnight and may wrap midnight (22:00 to 07:00). Equal or missing
/// bounds mean no quiet hours.
DateTime applyQuietHours(DateTime t, {int? startMinute, int? endMinute}) {
  if (startMinute == null || endMinute == null || startMinute == endMinute) return t;
  final m = t.hour * 60 + t.minute;
  final wraps = startMinute > endMinute;
  final quiet = wraps ? (m >= startMinute || m < endMinute) : (m >= startMinute && m < endMinute);
  if (!quiet) return t;
  final endsTomorrow = wraps && m >= startMinute;
  final day = DateTime(t.year, t.month, t.day + (endsTomorrow ? 1 : 0));
  return DateTime(day.year, day.month, day.day, endMinute ~/ 60, endMinute % 60);
}

String reminderKey(ServiceItem item, ReminderKind kind) =>
    '${item.id}|${kind.name}|${item.lastDoneDate.millisecondsSinceEpoch}|${item.lastDoneMileage}';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// When a not-yet-due item is projected to enter "due soon": the earlier of
/// the time lead date and the date the distance lead is reached at the
/// vehicle's driving pace. Null if neither can be projected.
({DateTime date, DueBasis basis})? _soonDate(
  ServiceItem item,
  Vehicle vehicle,
  ReminderSettings settings,
  DateTime today,
  double? milesPerMonth,
) {
  ({DateTime date, DueBasis basis})? best;
  void consider(DateTime date, DueBasis basis) {
    if (best == null || date.isBefore(best!.date)) best = (date: date, basis: basis);
  }

  final timeInterval = item.timeInterval;
  if (timeInterval != null) {
    consider(_day(item.lastDoneDate).add(timeInterval - settings.leadTime), DueBasis.time);
  }
  final interval = item.distanceIntervalMiles;
  if (interval != null && milesPerMonth != null && milesPerMonth > 0) {
    final untilLead = interval - (vehicle.odometerMiles - item.lastDoneMileage) - settings.leadDistanceMiles;
    final days = (untilLead / milesPerMonth * 30.4375).ceil();
    consider(today.add(Duration(days: days < 0 ? 0 : days)), DueBasis.distance);
  }
  return best;
}

/// Reminders to deliver, soonest first.
///
/// An item already due soon or overdue gets one now; one that is not yet due
/// gets one projected for when it will be. Anything in [alreadySent] is
/// skipped. Re-plan whenever mileage, items, parts or settings change.
List<PlannedReminder> planReminders({
  required List<ServiceItem> items,
  required Map<String, Vehicle> vehiclesById,
  required List<Part> shelf,
  required ReminderSettings settings,
  required DateTime now,
  Set<String> alreadySent = const {},
}) {
  if (!settings.pushEnabled) return const [];
  final today = _day(now);
  final planned = <PlannedReminder>[];

  DateTime deliverAt(DateTime date) {
    final at = date.isAfter(today) ? DateTime(date.year, date.month, date.day, reminderHour) : now;
    return applyQuietHours(
      at,
      startMinute: settings.quietHoursStartMinute,
      endMinute: settings.quietHoursEndMinute,
    );
  }

  for (final item in items) {
    final vehicle = vehiclesById[item.vehicleId];
    if (vehicle == null) continue;

    final status = computeStatus(item, currentMiles: vehicle.odometerMiles, today: today, reminders: settings);
    final parts = partsAvailability(item, shelf);
    final pace = averageMilesPerMonth(vehicle.odometerHistory);

    void add(ReminderKind kind, DateTime date, {required bool current, DueBasis? basis}) {
      final key = reminderKey(item, kind);
      if (alreadySent.contains(key)) return;
      planned.add(PlannedReminder(
        key: key,
        item: item,
        vehicle: vehicle,
        kind: kind,
        when: deliverAt(date),
        current: current,
        status: status,
        parts: parts,
        basis: basis,
      ));
    }

    switch (status.status) {
      case ServiceStatus.overdue:
        add(ReminderKind.overdue, today, current: true);
      case ServiceStatus.soon:
        add(ReminderKind.dueSoon, today, current: true);
        final due = estimateDueDate(item, currentMiles: vehicle.odometerMiles, today: today, milesPerMonth: pace);
        if (due != null) {
          add(ReminderKind.overdue, due.date.add(const Duration(days: 1)), current: false, basis: due.basis);
        }
      case ServiceStatus.ok:
        final soon = _soonDate(item, vehicle, settings, today, pace);
        if (soon != null) add(ReminderKind.dueSoon, soon.date, current: false, basis: soon.basis);
        final due = estimateDueDate(item, currentMiles: vehicle.odometerMiles, today: today, milesPerMonth: pace);
        if (due != null) {
          add(ReminderKind.overdue, due.date.add(const Duration(days: 1)), current: false, basis: due.basis);
        }
    }
  }

  planned.sort((a, b) => a.when.compareTo(b.when));
  return planned;
}
