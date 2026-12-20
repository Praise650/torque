import '../models/vehicle.dart';
import 'service_status.dart';
import 'verification.dart';

/// No road car shows more than this. Past it the number is a typo.
const int maxPlausibleMiles = 1500000;

/// Faster than this between two readings is not driving (about 40 mph, all day).
const int maxMilesPerDay = 1000;

/// A car averaging more than this per year, for its age, is worth a second look.
const int maxMilesPerYear = 100000;

/// Six-digit odometers wrap to 0 after 999,999; a drop from here is a rollover.
const int _rolloverFrom = 900000;
const int _rolloverTo = 100000;

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Every reading we know for [v]: the history, plus the current odometer if
/// the history does not end on it.
List<OdometerReading> odometerReadingsOf(Vehicle v) {
  final readings = [...v.odometerHistory]
    ..sort((a, b) => a.date.compareTo(b.date));
  final last = readings.isEmpty ? null : readings.last;
  if (last == null || last.miles != v.odometerMiles) {
    final at = v.lastSync ?? last?.date;
    if (at != null) readings.add(OdometerReading(at, v.odometerMiles));
  }
  return readings;
}

/// Checks an odometer reading of [miles] taken on [at] against [history]
/// (every known reading; see [odometerReadingsOf]).
///
/// Blocks what cannot be true (negative, absurdly high, in the future). Warns
/// about what is unlikely: lower than an earlier reading, higher than a later
/// one, more miles per day than anyone drives, or a very high mileage for the
/// car's age. Returns an empty list when nothing is wrong.
List<Finding> checkOdometer({
  required int miles,
  required DateTime at,
  required DateTime now,
  required List<OdometerReading> history,
  int? vehicleYear,
}) {
  if (miles < 0) {
    return [const Finding(FindingCode.odometerNegative, Severity.block)];
  }
  if (miles > maxPlausibleMiles) {
    return [Finding(FindingCode.odometerTooHigh, Severity.block, miles: miles)];
  }
  final found = <Finding>[];
  final day = _day(at);
  if (day.isAfter(_day(now))) {
    found.add(Finding(FindingCode.odometerInFuture, Severity.block, date: at));
  }

  final sorted = [...history]..sort((a, b) => a.date.compareTo(b.date));
  OdometerReading? before, after;
  for (final r in sorted) {
    if (!_day(r.date).isAfter(day)) {
      before = r;
    } else {
      after ??= r;
    }
  }

  if (before != null) {
    final rolledOver = before.miles >= _rolloverFrom && miles < _rolloverTo;
    if (miles < before.miles && !rolledOver) {
      found.add(
        Finding(
          FindingCode.odometerLowerThanBefore,
          Severity.warn,
          miles: miles,
          otherMiles: before.miles,
          date: before.date,
        ),
      );
    } else if (miles > before.miles) {
      // The same day counts as one day, so one reading cannot look instant.
      final days = daysBetween(before.date, at).clamp(1, 1 << 30);
      if ((miles - before.miles) / days > maxMilesPerDay) {
        found.add(
          Finding(
            FindingCode.odometerPaceTooHigh,
            Severity.warn,
            miles: miles,
            otherMiles: before.miles,
            date: before.date,
            days: days,
          ),
        );
      }
    }
  }
  if (after != null && miles > after.miles) {
    found.add(
      Finding(
        FindingCode.odometerHigherThanLater,
        Severity.warn,
        miles: miles,
        otherMiles: after.miles,
        date: after.date,
      ),
    );
  }

  if (vehicleYear != null) {
    final years = (at.year - vehicleYear + 1).clamp(1, 1 << 30);
    if (miles / years > maxMilesPerYear) {
      found.add(
        Finding(
          FindingCode.odometerHighForAge,
          Severity.warn,
          miles: miles,
          days: years,
        ),
      );
    }
  }
  return found;
}
