import '../models/service_log_entry.dart';
import '../models/vehicle.dart';
import 'odometer_check.dart';
import 'verification.dart';

/// A bill above this (in cents) is probably a misplaced decimal point.
const int veryHighCostCents = 1000000;

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Checks a service log [entry] against the vehicle's earlier [log] entries.
/// [itemNames] maps item id to name, for the messages.
///
/// Blocks an entry with no items or a date in the future. Warns about a repeat
/// of the same service on the same day, mileage out of order with the entries
/// either side, a date before the car existed, and a very large cost.
List<Finding> checkServiceLog({
  required ServiceLogEntry entry,
  required List<ServiceLogEntry> log,
  required Map<String, String> itemNames,
  required int vehicleYear,
  required DateTime now,
}) {
  final found = <Finding>[];
  if (entry.serviceItemIds.isEmpty) {
    found.add(const Finding(FindingCode.logNoItems, Severity.block));
  }
  final day = _day(entry.date);
  if (day.isAfter(_day(now))) {
    found.add(
      Finding(FindingCode.logInFuture, Severity.block, date: entry.date),
    );
  }
  if (entry.date.isBefore(DateTime(vehicleYear - 1))) {
    found.add(
      Finding(
        FindingCode.logBeforeVehicle,
        Severity.warn,
        date: entry.date,
        days: vehicleYear,
      ),
    );
  }

  final others = [
    for (final e in log)
      if (e.id != entry.id) e,
  ];

  for (final e in others) {
    if (_day(e.date) != day) continue;
    final both = [
      for (final id in entry.serviceItemIds)
        if (e.serviceItemIds.contains(id)) id,
    ];
    if (both.isEmpty) continue;
    found.add(
      Finding(
        FindingCode.logDuplicate,
        Severity.warn,
        date: e.date,
        items: [for (final id in both) itemNames[id] ?? id],
      ),
    );
  }

  // Mileage should not go backwards between days. Same-day entries have no
  // known order, so they are left out.
  ServiceLogEntry? previous, next;
  for (final e in others) {
    final d = _day(e.date);
    if (d.isBefore(day)) {
      if (previous == null || e.date.isAfter(previous.date)) previous = e;
    } else if (d.isAfter(day)) {
      if (next == null || e.date.isBefore(next.date)) next = e;
    }
  }
  if (previous != null && previous.mileage > entry.mileage) {
    found.add(
      Finding(
        FindingCode.logMileageBeforePrevious,
        Severity.warn,
        miles: entry.mileage,
        otherMiles: previous.mileage,
        date: previous.date,
      ),
    );
  }
  if (next != null && next.mileage < entry.mileage) {
    found.add(
      Finding(
        FindingCode.logMileageAfterNext,
        Severity.warn,
        miles: entry.mileage,
        otherMiles: next.mileage,
        date: next.date,
      ),
    );
  }

  final cost = entry.costCents;
  if (cost != null && cost > veryHighCostCents) {
    found.add(Finding(FindingCode.logCostVeryHigh, Severity.warn, miles: cost));
  }
  return found;
}

/// Everything to check before saving a log entry: the entry itself, and its
/// mileage as an odometer reading (a typo there moves the vehicle's odometer).
///
/// When the odometer check already says the mileage is out of order, the
/// separate "before previous service" / "after next service" warnings are left
/// out, since they report the same slip twice.
List<Finding> verifyServiceLog({
  required ServiceLogEntry entry,
  required Vehicle vehicle,
  required List<ServiceLogEntry> log,
  required Map<String, String> itemNames,
  required DateTime now,
}) {
  final byLog = checkServiceLog(
    entry: entry,
    log: log,
    itemNames: itemNames,
    vehicleYear: vehicle.year,
    now: now,
  );
  final byOdometer = checkOdometer(
    miles: entry.mileage,
    at: entry.date,
    now: now,
    history: odometerReadingsOf(vehicle),
    vehicleYear: vehicle.year,
  );
  final outOfOrder = byOdometer.any(
    (f) =>
        f.code == FindingCode.odometerLowerThanBefore ||
        f.code == FindingCode.odometerHigherThanLater,
  );
  return [
    for (final f in byLog)
      if (!(outOfOrder &&
          (f.code == FindingCode.logMileageBeforePrevious ||
              f.code == FindingCode.logMileageAfterNext)))
        f,
    ...byOdometer,
  ];
}
