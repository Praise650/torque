import 'package:equatable/equatable.dart';

enum Severity {
  /// Unusual but possible. The user can go ahead after reading it.
  warn,

  /// Cannot be right. Do not save.
  block,
}

enum FindingCode {
  // Odometer readings.
  odometerNegative,
  odometerTooHigh,
  odometerInFuture,
  odometerLowerThanBefore,
  odometerHigherThanLater,
  odometerPaceTooHigh,
  odometerHighForAge,

  // VIN.
  vinCheckDigit,

  // Service log entries.
  logNoItems,
  logInFuture,
  logBeforeVehicle,
  logDuplicate,
  logMileageBeforePrevious,
  logMileageAfterNext,
  logCostVeryHigh,
}

/// One thing a check found. Carries the numbers, not the sentence: the words
/// (and the user's units) are applied at the UI edge, in
/// `lib/ui/verification_copy.dart`.
class Finding extends Equatable {
  const Finding(
    this.code,
    this.severity, {
    this.miles,
    this.otherMiles,
    this.date,
    this.days,
    this.items = const [],
  });

  final FindingCode code;
  final Severity severity;

  /// The value the user entered (miles, or cents for a cost finding).
  final int? miles;

  /// The reading or entry it was compared with.
  final int? otherMiles;

  /// Date of that other reading or entry.
  final DateTime? date;
  final int? days;

  /// Names of the service items involved.
  final List<String> items;

  bool get isBlock => severity == Severity.block;

  @override
  List<Object?> get props => [
    code,
    severity,
    miles,
    otherMiles,
    date,
    days,
    items,
  ];
}

extension FindingList on List<Finding> {
  bool get blocked => any((f) => f.isBlock);
  List<Finding> get blocks => [
    for (final f in this)
      if (f.isBlock) f,
  ];
  List<Finding> get warnings => [
    for (final f in this)
      if (!f.isBlock) f,
  ];
}

/// Thrown by a cubit when it is asked to save something the checks reject, or
/// something with warnings that was not confirmed. The UI normally asks first
/// (the checks are plain functions), so this is the safety net.
class VerificationException implements Exception {
  const VerificationException(this.findings);

  final List<Finding> findings;

  @override
  String toString() =>
      'VerificationException(${findings.map((f) => f.code.name).join(', ')})';
}
