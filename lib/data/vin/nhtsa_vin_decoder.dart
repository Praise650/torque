import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/domain.dart';

/// Decodes VINs with NHTSA's free vPIC API (https://vpic.nhtsa.dot.gov/api/).
class NhtsaVinDecoder implements VinDecoder {
  NhtsaVinDecoder({http.Client? client, this.timeout = const Duration(seconds: 10)})
      : _client = client ?? http.Client();

  final http.Client _client;
  final Duration timeout;

  @override
  Future<VinDecodeResult> decode(String vin) async {
    try {
      final res = await _client
          .get(Uri.https('vpic.nhtsa.dot.gov', '/api/vehicles/DecodeVinValues/$vin', {'format': 'json'}))
          .timeout(timeout);
      if (res.statusCode != 200) return const VinDecodeError(VinDecodeFailure.unreachable);
      final body = jsonDecode(res.body);
      if (body is! Map<String, dynamic>) return const VinDecodeError(VinDecodeFailure.unreachable);
      return parseVpicResponse(body);
    } catch (_) {
      // Network errors, timeouts and malformed JSON all mean "try manually".
      return const VinDecodeError(VinDecodeFailure.unreachable);
    }
  }
}

/// Maps a vPIC `DecodeVinValues` response. Needs a year, make and model;
/// everything else is optional.
VinDecodeResult parseVpicResponse(Map<String, dynamic> body) {
  final results = body['Results'];
  if (results is! List || results.isEmpty || results.first is! Map) {
    return const VinDecodeError(VinDecodeFailure.notRecognised);
  }
  final r = results.first as Map;

  String? text(String key) {
    final v = r[key];
    if (v is! String) return null;
    final t = v.trim();
    return t.isEmpty || t == 'Not Applicable' ? null : t;
  }

  final year = int.tryParse(text('ModelYear') ?? '');
  final make = text('Make');
  final model = text('Model');
  if (year == null || make == null || model == null) {
    return const VinDecodeError(VinDecodeFailure.notRecognised);
  }

  final electrification = text('ElectrificationLevel') ?? '';
  final fuel = text('FuelTypePrimary') ?? '';
  final powertrain = electrification.startsWith('BEV') || (fuel == 'Electric' && electrification.isEmpty)
      ? Powertrain.ev
      : electrification.isNotEmpty && !electrification.startsWith('Mild')
          ? Powertrain.hybrid
          : Powertrain.gas;

  final hp = double.tryParse(text('EngineHP') ?? '');
  return VinDecoded(DecodedVehicle(
    year: year,
    make: _titleCase(make),
    model: model,
    trim: text('Trim'),
    powertrain: powertrain,
    engine: powertrain == Powertrain.ev ? null : _engine(text('DisplacementL'), text('EngineConfiguration'), text('EngineCylinders')),
    output: hp == null ? null : '${hp.round()} hp',
    transmission: text('TransmissionStyle'),
  ));
}

/// "2.0L I4", "3.5L V6", or just the parts that are known.
String? _engine(String? displacement, String? configuration, String? cylinders) {
  final d = double.tryParse(displacement ?? '');
  final layout = switch (configuration) {
    final c? when c.startsWith('In-Line') => 'I',
    final c? when c.startsWith('V-Shaped') => 'V',
    final c? when c.startsWith('Flat') || c.startsWith('Horizontally') => 'H',
    _ => null,
  };
  final cyl = int.tryParse(cylinders ?? '');
  final parts = [
    if (d != null) '${d.toStringAsFixed(1)}L',
    if (cyl != null) '${layout ?? ''}$cyl' else if (layout != null) layout,
  ];
  return parts.isEmpty ? null : parts.join(' ');
}

/// vPIC returns makes in capitals ("MAZDA", "MERCEDES-BENZ"). Words of four or
/// more capitals are cased; short ones ("BMW", "KIA", "RAM") stay as is.
String _titleCase(String s) => s.replaceAllMapped(
      RegExp(r'[A-Z]{4,}'),
      (m) => '${m[0]![0]}${m[0]!.substring(1).toLowerCase()}',
    );
