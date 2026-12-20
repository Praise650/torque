import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/transit.dart';

/// Finds bus stops and their route numbers in OpenStreetMap through the public
/// Overpass API. Results are cached in memory for the life of the app.
///
/// The public servers are shared: keep radii small and don't call per frame.
class OverpassTransitFinder implements TransitStopFinder {
  OverpassTransitFinder({
    http.Client? client,
    this.timeout = const Duration(seconds: 12),
    this.host = 'overpass-api.de',
  }) : _client = client ?? http.Client();

  final http.Client _client;
  final Duration timeout;
  final String host;
  final Map<String, List<TransitStop>> _cache = {};

  @override
  Future<List<TransitStop>?> near(
    double lat,
    double lng, {
    int radiusMeters = 500,
  }) async {
    // About 100 m grid: nearby asks share one request.
    final key =
        '${lat.toStringAsFixed(3)},${lng.toStringAsFixed(3)},$radiusMeters';
    final cached = _cache[key];
    if (cached != null) return _sorted(cached, lat, lng);
    try {
      final res = await _client
          .post(
            Uri.https(host, '/api/interpreter'),
            headers: const {'User-Agent': 'torque-app'},
            body: {'data': overpassQuery(lat, lng, radiusMeters)},
          )
          .timeout(timeout);
      if (res.statusCode != 200) return null;
      final body = jsonDecode(utf8.decode(res.bodyBytes));
      if (body is! Map<String, dynamic>) return null;
      final stops = parseOverpassStops(body);
      _cache[key] = stops;
      return _sorted(stops, lat, lng);
    } catch (_) {
      // Network errors, timeouts and malformed JSON all mean "no transit info".
      return null;
    }
  }

  List<TransitStop> _sorted(List<TransitStop> stops, double lat, double lng) =>
      [...stops]..sort(
        (a, b) => distanceMeters(
          lat,
          lng,
          a.lat,
          a.lng,
        ).compareTo(distanceMeters(lat, lng, b.lat, b.lng)),
      );
}

/// Bus stops around the point, then the bus routes that use them.
String overpassQuery(double lat, double lng, int radius) =>
    '[out:json][timeout:10];'
    '(node(around:$radius,$lat,$lng)[highway=bus_stop];'
    'node(around:$radius,$lat,$lng)[public_transport=platform][bus=yes];)->.s;'
    '.s out body;'
    'rel(bn.s)[route=bus];'
    'out body;';

/// Turns an Overpass response (stop nodes plus route relations) into stops.
/// Unnamed stops with no route are dropped: they tell the user nothing.
List<TransitStop> parseOverpassStops(Map<String, dynamic> body) {
  final elements = body['elements'];
  if (elements is! List) return const [];

  final routesByNode = <int, List<String>>{};
  for (final e in elements) {
    if (e is! Map || e['type'] != 'relation') continue;
    final tags = e['tags'];
    final ref = tags is Map ? tags['ref'] : null;
    final members = e['members'];
    if (ref is! String || ref.trim().isEmpty || members is! List) continue;
    for (final m in members) {
      if (m is Map && m['type'] == 'node' && m['ref'] is int) {
        final list = routesByNode.putIfAbsent(m['ref'] as int, () => []);
        if (!list.contains(ref.trim())) list.add(ref.trim());
      }
    }
  }

  final stops = <TransitStop>[];
  final seen = <int>{};
  for (final e in elements) {
    if (e is! Map || e['type'] != 'node') continue;
    final id = e['id'];
    final lat = e['lat'];
    final lon = e['lon'];
    if (id is! int || lat is! num || lon is! num || !seen.add(id)) continue;
    final tags = e['tags'] is Map ? e['tags'] as Map : const {};
    final name = (tags['name'] is String
        ? (tags['name'] as String).trim()
        : '');
    final routes = routesByNode[id] ?? const <String>[];
    if (name.isEmpty && routes.isEmpty) continue;
    stops.add(
      TransitStop(
        id: 'osm-$id',
        name: name.isEmpty ? 'Bus stop' : name,
        lat: lat.toDouble(),
        lng: lon.toDouble(),
        routes: routes,
      ),
    );
  }
  return stops;
}
