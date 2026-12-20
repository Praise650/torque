import 'verification.dart';

/// Result of the VIN check-digit test.
enum VinCheck {
  /// North American VIN whose 9th character matches the other 16.
  valid,

  /// North American VIN whose 9th character does not match: nearly always a
  /// mistyped or misread character.
  invalid,

  /// Not a VIN the check applies to (wrong shape, or built outside North
  /// America, where the check digit is optional and often not a real check).
  notApplicable,
}

const _weights = [8, 7, 6, 5, 4, 3, 2, 10, 0, 9, 8, 7, 6, 5, 4, 3, 2];

/// Transliteration from 49 CFR 565.15: digits count as themselves.
const _letterValues = {
  'A': 1, 'B': 2, 'C': 3, 'D': 4, 'E': 5, 'F': 6, 'G': 7, 'H': 8, //
  'J': 1, 'K': 2, 'L': 3, 'M': 4, 'N': 5, 'P': 7, 'R': 9, //
  'S': 2, 'T': 3, 'U': 4, 'V': 5, 'W': 6, 'X': 7, 'Y': 8, 'Z': 9,
};

/// The check digit a VIN's 9th position should hold (`0`-`9` or `X`), or null
/// if [vin] has a character that has no value (I, O, Q, punctuation) or is not
/// 17 long.
String? expectedCheckDigit(String vin) {
  final v = vin.toUpperCase();
  if (v.length != 17) return null;
  var sum = 0;
  for (var i = 0; i < 17; i++) {
    final c = v[i];
    final value = int.tryParse(c) ?? _letterValues[c];
    if (value == null) return null;
    sum += value * _weights[i];
  }
  final r = sum % 11;
  return r == 10 ? 'X' : '$r';
}

/// Tests [vin] (any case) against its check digit. Only North American VINs
/// (first character 1 to 5: US, Canada, Mexico) are tested.
VinCheck checkVinDigit(String vin) {
  final v = vin.toUpperCase();
  final expected = expectedCheckDigit(v);
  if (expected == null) return VinCheck.notApplicable;
  if (!'12345'.contains(v[0])) return VinCheck.notApplicable;
  return v[8] == expected ? VinCheck.valid : VinCheck.invalid;
}

/// Findings for a VIN the user is about to look up. A warning, not a block:
/// the shape is valid and the decoder may still recognise it.
List<Finding> verifyVin(String vin) => checkVinDigit(vin) == VinCheck.invalid
    ? const [Finding(FindingCode.vinCheckDigit, Severity.warn)]
    : const [];
