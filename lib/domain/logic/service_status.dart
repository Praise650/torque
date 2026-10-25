import '../models/enums.dart';
import '../models/service_item.dart';
import '../models/user.dart';

DateTime _dateOnly(DateTime d) => DateTime.utc(d.year, d.month, d.day);

/// Calendar days from [from] to [to], ignoring time of day.
int daysBetween(DateTime from, DateTime to) =>
    _dateOnly(to).difference(_dateOnly(from)).inDays;

/// Derived state of a [ServiceItem] at a point in time.
class ItemStatus {
  const ItemStatus({
    required this.status,
    this.remainingMiles,
    this.remainingDays,
    this.distanceProgress,
    this.timeProgress,
  });

  final ServiceStatus status;

  /// Negative once past due. Null when the item has no such interval.
  final int? remainingMiles;
  final int? remainingDays;

  /// Fraction of the interval used; above 1.0 when overdue (1.06 = 106%).
  final double? distanceProgress;
  final double? timeProgress;

  /// The larger of the two progress values, for a single progress bar.
  double get progress {
    final d = distanceProgress, t = timeProgress;
    if (d == null) return t ?? 0;
    if (t == null) return d;
    return d > t ? d : t;
  }
}

/// remaining = interval − (current − lastDone), per dimension. The worse
/// dimension decides: overdue if either is below 0, due soon if either is
/// within the lead time (inclusive), otherwise ok. Exactly 0 remaining is
/// "soon", not overdue.
ItemStatus computeStatus(
  ServiceItem item, {
  required int currentMiles,
  required DateTime today,
  ReminderSettings reminders = const ReminderSettings(),
}) {
  int? remainingMiles;
  double? distanceProgress;
  final interval = item.distanceIntervalMiles;
  if (interval != null) {
    final used = currentMiles - item.lastDoneMileage;
    remainingMiles = interval - used;
    distanceProgress = interval > 0 ? used / interval : null;
  }

  int? remainingDays;
  double? timeProgress;
  final timeInterval = item.timeInterval;
  if (timeInterval != null) {
    final used = daysBetween(item.lastDoneDate, today);
    remainingDays = timeInterval.inDays - used;
    timeProgress = timeInterval.inDays > 0 ? used / timeInterval.inDays : null;
  }

  final overdue = (remainingMiles != null && remainingMiles < 0) ||
      (remainingDays != null && remainingDays < 0);
  final soon = (remainingMiles != null && remainingMiles <= reminders.leadDistanceMiles) ||
      (remainingDays != null && remainingDays <= reminders.leadTime.inDays);

  return ItemStatus(
    status: overdue
        ? ServiceStatus.overdue
        : soon
            ? ServiceStatus.soon
            : ServiceStatus.ok,
    remainingMiles: remainingMiles,
    remainingDays: remainingDays,
    distanceProgress: distanceProgress,
    timeProgress: timeProgress,
  );
}
