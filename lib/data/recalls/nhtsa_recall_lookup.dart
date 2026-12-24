import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/domain.dart';
import '../../domain/recall_lookup.dart';

/// NHTSA's free recalls API (https://www.nhtsa.gov/nhtsa-datasets-and-apis).
/// US campaigns only.
class NhtsaRecallLookup implements RecallLookup {
  NhtsaRecallLookup({http.Client? client, this.timeout = const Duration(seconds: 10)})
      : _client = client ?? http.Client();

  final http.Client _client;
  final Duration timeout;

  @override
  Future<List<Recall>?> lookup(Vehicle vehicle) async {
    try {
      final res = await _client
          .get(Uri.https('api.nhtsa.gov', '/recalls/recallsByVehicle', {
            'make': vehicle.make,
            'model': vehicle.model,
            'modelYear': '${vehicle.year}',
          }))
          .timeout(timeout);
      // The API answers 400, with an empty result list, when it has nothing
      // for the vehicle.
      if (res.statusCode != 200 && res.statusCode != 400) return null;
      final recalls = parseRecalls(jsonDecode(res.body), vehicleId: vehicle.id);
      if (res.statusCode == 400 && (recalls == null || recalls.isNotEmpty)) return null;
      return recalls;
    } catch (_) {
      return null;
    }
  }
}

/// Null if [body] is not a recalls response. Entries without a campaign number
/// or summary are skipped, and repeated campaigns are kept once.
List<Recall>? parseRecalls(Object? body, {required String vehicleId}) {
  if (body is! Map || body['results'] is! List) return null;
  final byId = <String, Recall>{};
  for (final r in body['results'] as List) {
    if (r is! Map) continue;
    String? text(String key) {
      final v = r[key];
      if (v is! String) return null;
      // Source text uses double spaces between sentences.
      final t = v.replaceAll(RegExp(r'\s+'), ' ').trim();
      return t.isEmpty ? null : t;
    }

    final id = text('NHTSACampaignNumber');
    final summary = text('Summary');
    if (id == null || summary == null) continue;
    byId[id] = Recall(
      campaignId: id,
      vehicleId: vehicleId,
      summary: summary,
      component: text('Component'),
      consequence: text('Consequence'),
      remedy: text('Remedy'),
      parkIt: r['parkIt'] == true,
      parkOutside: r['parkOutSide'] == true,
      reportedOn: _date(text('ReportReceivedDate')),
    );
  }
  return byId.values.toList();
}

/// "18/09/2024" (day first).
DateTime? _date(String? s) {
  final m = RegExp(r'^(\d{2})/(\d{2})/(\d{4})$').firstMatch(s ?? '');
  return m == null ? null : DateTime(int.parse(m[3]!), int.parse(m[2]!), int.parse(m[1]!));
}
