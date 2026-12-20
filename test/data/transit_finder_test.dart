import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:torque/data/transit/overpass_transit_finder.dart';
import 'package:torque/domain/domain.dart';

Map<String, dynamic> response() => {
      'elements': [
        {'type': 'node', 'id': 1, 'lat': 45.5, 'lon': -122.6, 'tags': {'name': 'Elm & 3rd', 'highway': 'bus_stop'}},
        {'type': 'node', 'id': 2, 'lat': 45.501, 'lon': -122.6, 'tags': {'highway': 'bus_stop'}}, // unnamed, no route
        {'type': 'node', 'id': 3, 'lat': 45.5001, 'lon': -122.6, 'tags': {'highway': 'bus_stop'}}, // unnamed, has route
        {'type': 'node', 'id': 1, 'lat': 45.5, 'lon': -122.6}, // duplicate
        {
          'type': 'relation',
          'id': 10,
          'tags': {'route': 'bus', 'ref': '14'},
          'members': [
            {'type': 'node', 'ref': 1, 'role': 'platform'},
            {'type': 'node', 'ref': 3, 'role': 'platform'},
            {'type': 'way', 'ref': 99, 'role': ''},
          ],
        },
        {
          'type': 'relation',
          'id': 11,
          'tags': {'route': 'bus', 'ref': '6'},
          'members': [
            {'type': 'node', 'ref': 1, 'role': 'stop'},
          ],
        },
      ],
    };

void main() {
  test('distanceMeters is about right', () {
    // 0.001 degrees of latitude is ~111 m.
    expect(distanceMeters(45.5, -122.6, 45.501, -122.6), closeTo(111, 1));
    expect(distanceMeters(45.5, -122.6, 45.5, -122.6), 0);
  });

  group('parseOverpassStops', () {
    test('joins routes to stops and drops useless ones', () {
      final stops = parseOverpassStops(response());
      expect(stops.map((s) => s.id), ['osm-1', 'osm-3']);
      expect(stops[0].name, 'Elm & 3rd');
      expect(stops[0].routes, ['14', '6']);
      expect(stops[1].name, 'Bus stop');
      expect(stops[1].routes, ['14']);
    });

    test('malformed bodies give no stops', () {
      expect(parseOverpassStops({}), isEmpty);
      expect(parseOverpassStops({'elements': 'x'}), isEmpty);
    });
  });

  group('OverpassTransitFinder', () {
    test('sorts nearest first and caches nearby asks', () async {
      var calls = 0;
      final finder = OverpassTransitFinder(
        client: MockClient((req) async {
          calls++;
          expect(req.bodyFields['data'], contains('around:500,45.5,-122.6'));
          return http.Response(jsonEncode(response()), 200);
        }),
      );
      final a = await finder.near(45.5, -122.6);
      expect(a!.map((s) => s.id), ['osm-1', 'osm-3']);
      // Same ~100 m cell, different point: answered from the cache, re-sorted.
      final b = await finder.near(45.50049, -122.6);
      expect(b!.first.id, 'osm-3');
      expect(calls, 1);
    });

    test('null on server error, bad JSON and exceptions', () async {
      for (final handler in <Future<http.Response> Function(http.Request)>[
        (_) async => http.Response('busy', 429),
        (_) async => http.Response('not json', 200),
        (_) async => throw http.ClientException('offline'),
      ]) {
        expect(await OverpassTransitFinder(client: MockClient(handler)).near(1, 1), isNull);
      }
    });
  });
}
