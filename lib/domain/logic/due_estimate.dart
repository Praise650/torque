import '../models/service_item.dart';
import '../models/vehicle.dart';
import 'service_status.dart';

const double _daysPerMonth = 30.4375;

enum DueBasis { distance, time }

class DueEstimate {
  const DueEstimate(this.date, this.basis);

  final DateTime date;

  /// Which interval is expected to hit first.
  final DueBasis basis;
}

/// Average miles/month from odometer readings (oldest or newest first).
/// Null when fewer than two readings or the span is under 7 days (too noisy).
double? averageMilesPerMonth(List<OdometerReading> readings) {
  if (readings.length < 2) return null;
  final sorted = [...readings]..sort((a, b) => a.date.compareTo(b.date));
  final days = daysBetween(sorted.first.date, sorted.last.date);
  if (days < 7) return null;
  final miles = sorted.last.miles - sorted.first.miles;
  if (miles < 0) return null;
  return miles / (days / _daysPerMonth);
}

/// Estimated due date: the earlier of the time-based due date and the date
/// the vehicle is projected to reach the distance interval at
/// [milesPerMonth]. Null if neither can be projected.
DueEstimate? estimateDueDate(
  ServiceItem item, {
  required int currentMiles,
  required DateTime today,
  double? milesPerMonth,
}) {
  DueEstimate? byDistance;
  final interval = item.distanceIntervalMiles;
  if (interval != null && milesPerMonth != null && milesPerMonth > 0) {
    final remaining = interval - (currentMiles - item.lastDoneMileage);
    final days = (remaining / milesPerMonth * _daysPerMonth).ceil();
    byDistance = DueEstimate(
      _dateOnlyLocal(today).add(Duration(days: days < 0 ? 0 : days)),
      DueBasis.distance,
    );
  }

  DueEstimate? byTime;
  final timeInterval = item.timeInterval;
  if (timeInterval != null) {
    byTime = DueEstimate(
      _dateOnlyLocal(item.lastDoneDate).add(timeInterval),
      DueBasis.time,
    );
  }

  if (byDistance == null) return byTime;
  if (byTime == null) return byDistance;
  return byTime.date.isBefore(byDistance.date) ? byTime : byDistance;
}

DateTime _dateOnlyLocal(DateTime d) => DateTime(d.year, d.month, d.day);
