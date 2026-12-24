import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:torque/data/recalls/nhtsa_recall_lookup.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';

void main() {
  final car = SampleData().vehicles.first;

  String body(List<Map<String, Object?>> results) => jsonEncode({'Count': results.length, 'results': results});

  const campaign = {
    'NHTSACampaignNumber': '24V695000',
    'Summary': 'Software error.  Air bags may deploy too hard.',
    'Component': 'AIR BAGS',
    'Consequence': 'Injury risk.',
    'Remedy': 'Dealers update software.',
    'ReportReceivedDate': '18/09/2024',
    'parkIt': true,
    'parkOutSide': false,
  };

  NhtsaRecallLookup lookup(int status, String responseBody, [void Function(Uri)? onUrl]) => NhtsaRecallLookup(
        client: MockClient((req) async {
          onUrl?.call(req.url);
          return http.Response(responseBody, status);
        }),
      );

  test('asks by make, model and year, never sending the VIN', () async {
    late Uri url;
    await lookup(200, body([]), (u) => url = u).lookup(car);
    expect(url.host, 'api.nhtsa.gov');
    expect(url.queryParameters, {'make': car.make, 'model': car.model, 'modelYear': '${car.year}'});
    expect(url.toString(), isNot(contains(car.vin)));
  });

  test('parses a campaign', () async {
    final r = (await lookup(200, body([campaign, campaign, {'Summary': 'no id'}])).lookup(car))!.single;
    expect((r.campaignId, r.shortId, r.vehicleId), ('24V695000', '24V-695', car.id));
    expect(r.summary, 'Software error. Air bags may deploy too hard.');
    expect((r.component, r.consequence, r.remedy), ('AIR BAGS', 'Injury risk.', 'Dealers update software.'));
    expect((r.parkIt, r.parkOutside, r.reportedOn), (true, false, DateTime(2024, 9, 18)));
    expect(r.status, RecallStatus.open);
  });

  test('400 with no results means nothing found', () async {
    expect(await lookup(400, body([])).lookup(car), isEmpty);
  });

  test('failures are null, not "no recalls"', () async {
    expect(await lookup(500, body([])).lookup(car), isNull);
    expect(await lookup(400, '{"message":"bad"}').lookup(car), isNull);
    expect(await lookup(400, body([campaign])).lookup(car), isNull);
    expect(await lookup(200, '<html>').lookup(car), isNull);
    final offline = NhtsaRecallLookup(client: MockClient((_) async => throw http.ClientException('offline')));
    expect(await offline.lookup(car), isNull);
  });
}
