import '../domain/domain.dart';
import '../domain/units.dart';
import 'format.dart';

/// The words for a [Finding], in the user's units. Findings carry numbers, not
/// sentences, so the same check can be shown in miles or kilometres.
String findingText(Finding f, Units units) {
  String dist(int? miles) => units.formatDistance(miles ?? 0);
  String when(DateTime? d) => d == null ? '' : formatDate(d);

  switch (f.code) {
    case FindingCode.odometerNegative:
      return 'The odometer can\'t be negative.';
    case FindingCode.odometerTooHigh:
      return 'That\'s more than any car\'s odometer shows. Check for an extra digit.';
    case FindingCode.odometerInFuture:
      return 'That reading is dated ${when(f.date)}, which hasn\'t happened yet.';
    case FindingCode.odometerLowerThanBefore:
      final gap = (f.otherMiles ?? 0) - (f.miles ?? 0);
      return '${dist(f.miles)} is ${units.formatDistance(gap)} lower than your ${dist(f.otherMiles)} reading on ${when(f.date)}. '
          'Odometers don\'t go backwards.';
    case FindingCode.odometerHigherThanLater:
      return '${dist(f.miles)} is higher than your later ${dist(f.otherMiles)} reading on ${when(f.date)}.';
    case FindingCode.odometerPaceTooHigh:
      final driven = (f.miles ?? 0) - (f.otherMiles ?? 0);
      final days = f.days ?? 1;
      return '${units.formatDistance(driven)} in $days ${days == 1 ? 'day' : 'days'} is more than '
          '${units.formatDistance(maxMilesPerDay)} a day. Check for an extra digit.';
    case FindingCode.odometerHighForAge:
      return '${dist(f.miles)} is more than ${units.formatDistance(maxMilesPerYear)} a year for this car.';

    case FindingCode.vinCheckDigit:
      return 'This VIN\'s check digit (the 9th character) doesn\'t match the rest. '
          'There\'s probably a mistyped character.';

    case FindingCode.logNoItems:
      return 'Choose at least one thing that was done.';
    case FindingCode.logInFuture:
      return 'That date is in the future. A service can only be logged once it\'s done.';
    case FindingCode.logBeforeVehicle:
      return '${when(f.date)} is before this car\'s ${f.days} model year.';
    case FindingCode.logDuplicate:
      final what = f.items.join(', ');
      return 'You already logged $what on ${when(f.date)}.';
    case FindingCode.logMileageBeforePrevious:
      return 'Your ${when(f.date)} service was at ${dist(f.otherMiles)}, so ${dist(f.miles)} later is lower.';
    case FindingCode.logMileageAfterNext:
      return 'Your ${when(f.date)} service was at ${dist(f.otherMiles)}, so ${dist(f.miles)} earlier is higher.';
    case FindingCode.logCostVeryHigh:
      return '\$${((f.miles ?? 0) / 100).toStringAsFixed(2)} is a very large bill. Check the decimal point.';
  }
}

/// Heading above a list of findings.
String findingsHeading(List<Finding> findings) => findings.blocked
    ? 'Fix this before saving'
    : findings.length == 1
    ? 'Check this'
    : 'Check these';
