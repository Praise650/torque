import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:torque/data/vin/nhtsa_vin_decoder.dart';
import 'package:torque/domain/domain.dart';

Map<String, dynamic> vpic(Map<String, String> fields) => {
      'Count': 1,
      'Results': [fields],
    };

DecodedVehicle decoded(VinDecodeResult r) => (r as VinDecoded).vehicle;

void main() {
  test('normalizeVin and isPlausibleVin', () {
    expect(normalizeVin(' jm1ndam75l0100001 '), 'JM1NDAM75L0100001');
    expect(normalizeVin('jm1-ndam-75l0-100001'), 'JM1NDAM75L0100001');
    expect(isPlausibleVin('JM1NDAM75L0100001'), isTrue);
    expect(isPlausibleVin('JM1NDAM75L010000'), isFalse); // 16
    expect(isPlausibleVin('JM1NDAM75L01000011'), isFalse); // 18
    expect(isPlausibleVin('JM1NDAM75L010000I'), isFalse); // I is never valid
    expect(isPlausibleVin('JM1NDAM75L010000O'), isFalse);
    expect(isPlausibleVin('JM1NDAM75L010000Q'), isFalse);
  });

  group('parseVpicResponse', () {
    test('gas car', () {
      final v = decoded(parseVpicResponse(vpic({
        'ModelYear': '2020',
        'Make': 'MAZDA',
        'Model': 'MX-5 Miata RF',
        'Trim': 'Grand Touring',
        'FuelTypePrimary': 'Gasoline',
        'ElectrificationLevel': 'Not Applicable',
        'DisplacementL': '1.9982',
        'EngineCylinders': '4',
        'EngineConfiguration': 'In-Line',
        'EngineHP': '181',
        'TransmissionStyle': 'Manual/Standard',
      })));
      expect(v.displayName, '2020 Mazda MX-5 Miata RF');
      expect(v.trim, 'Grand Touring');
      expect(v.powertrain, Powertrain.gas);
      expect(v.engine, '2.0L I4');
      expect(v.output, '181 hp');
      expect(v.transmission, 'Manual/Standard');
    });

    test('battery electric has no engine', () {
      final v = decoded(parseVpicResponse(vpic({
        'ModelYear': '2023',
        'Make': 'HYUNDAI',
        'Model': 'Ioniq 5',
        'FuelTypePrimary': 'Electric',
        'ElectrificationLevel': 'BEV (Battery Electric Vehicle)',
        'DisplacementL': '',
        'EngineCylinders': '',
      })));
      expect(v.powertrain, Powertrain.ev);
      expect(v.engine, isNull);
    });

    test('hybrids, with mild hybrids counted as gas', () {
      Powertrain of(String level) => decoded(parseVpicResponse(vpic({
            'ModelYear': '2022',
            'Make': 'TOYOTA',
            'Model': 'RAV4',
            'ElectrificationLevel': level,
          }))).powertrain;
      expect(of('HEV (Hybrid Electric Vehicle)'), Powertrain.hybrid);
      expect(of('PHEV (Plug-in Hybrid Electric Vehicle)'), Powertrain.hybrid);
      expect(of('Mild HEV (Mild Hybrid Electric Vehicle)'), Powertrain.gas);
    });

    test('make casing keeps short names and hyphenated words', () {
      String make(String m) =>
          decoded(parseVpicResponse(vpic({'ModelYear': '2020', 'Make': m, 'Model': 'X'}))).make;
      expect(make('BMW'), 'BMW');
      expect(make('MERCEDES-BENZ'), 'Mercedes-Benz');
      expect(make('Land Rover'), 'Land Rover');
    });

    test('needs year, make and model', () {
      for (final missing in ['ModelYear', 'Make', 'Model']) {
        final fields = {'ModelYear': '2020', 'Make': 'MAZDA', 'Model': 'MX-5'}..[missing] = '';
        final r = parseVpicResponse(vpic(fields));
        expect(r, isA<VinDecodeError>());
        expect((r as VinDecodeError).failure, VinDecodeFailure.notRecognised);
      }
      expect(parseVpicResponse({'Results': []}), isA<VinDecodeError>());
      expect(parseVpicResponse({}), isA<VinDecodeError>());
    });
  });

  group('NhtsaVinDecoder', () {
    test('requests the vPIC endpoint and parses the answer', () async {
      late Uri requested;
      final decoder = NhtsaVinDecoder(
        client: MockClient((req) async {
          requested = req.url;
          return http.Response(
            jsonEncode(vpic({'ModelYear': '2020', 'Make': 'MAZDA', 'Model': 'MX-5'})),
            200,
          );
        }),
      );
      final r = await decoder.decode('JM1NDAM75L0100001');
      expect(requested.host, 'vpic.nhtsa.dot.gov');
      expect(requested.path, '/api/vehicles/DecodeVinValues/JM1NDAM75L0100001');
      expect(requested.queryParameters['format'], 'json');
      expect(decoded(r).make, 'Mazda');
    });

    test('server errors, bad bodies, exceptions and timeouts are "unreachable"', () async {
      Future<VinDecodeFailure> failure(http.Client c, {Duration? timeout}) async {
        final r = await NhtsaVinDecoder(client: c, timeout: timeout ?? const Duration(seconds: 1))
            .decode('JM1NDAM75L0100001');
        return (r as VinDecodeError).failure;
      }

      expect(await failure(MockClient((_) async => http.Response('', 503))), VinDecodeFailure.unreachable);
      expect(await failure(MockClient((_) async => http.Response('not json', 200))), VinDecodeFailure.unreachable);
      expect(await failure(MockClient((_) async => http.Response('[]', 200))), VinDecodeFailure.unreachable);
      expect(await failure(MockClient((_) async => throw http.ClientException('offline'))),
          VinDecodeFailure.unreachable);
      expect(
        await failure(
          MockClient((_) => Future.delayed(const Duration(seconds: 1), () => http.Response('{}', 200))),
          timeout: const Duration(milliseconds: 10),
        ),
        VinDecodeFailure.unreachable,
      );
    });
  });
}
