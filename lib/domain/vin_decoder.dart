import 'models/enums.dart';

/// 17 characters, letters and digits except I, O and Q.
final _vinPattern = RegExp(r'^[A-HJ-NPR-Z0-9]{17}$');

/// Uppercases and strips spaces and dashes, as typed or pasted.
String normalizeVin(String input) => input.toUpperCase().replaceAll(RegExp(r'[\s-]'), '');

/// Whether [vin] (already normalized) has a valid shape. The check digit is
/// not enforced: it only applies to North American vehicles.
bool isPlausibleVin(String vin) => _vinPattern.hasMatch(vin);

/// What a VIN decode tells us. Specs are null when the source has no value.
class DecodedVehicle {
  const DecodedVehicle({
    required this.year,
    required this.make,
    required this.model,
    this.trim,
    required this.powertrain,
    this.engine,
    this.output,
    this.transmission,
  });

  final int year;
  final String make;
  final String model;
  final String? trim;
  final Powertrain powertrain;
  final String? engine;

  /// e.g. "181 hp".
  final String? output;
  final String? transmission;

  String get displayName => '$year $make $model';
}

sealed class VinDecodeResult {
  const VinDecodeResult();
}

class VinDecoded extends VinDecodeResult {
  const VinDecoded(this.vehicle);

  final DecodedVehicle vehicle;
}

enum VinDecodeFailure {
  /// The service answered but could not identify the vehicle.
  notRecognised,

  /// No connection, timeout or a server error.
  unreachable,
}

class VinDecodeError extends VinDecodeResult {
  const VinDecodeError(this.failure);

  final VinDecodeFailure failure;
}

abstract interface class VinDecoder {
  /// [vin] must be normalized and plausible. Never throws.
  Future<VinDecodeResult> decode(String vin);
}
