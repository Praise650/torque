import 'dart:math' as math;

/// A public-transport stop near a point.
class TransitStop {
  const TransitStop({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    this.routes = const [],
  });

  /// Stable across lookups, e.g. "osm-123".
  final String id;
  final String name;
  final double lat;
  final double lng;

  /// Route numbers serving the stop, e.g. ["14", "6"]. Empty when unknown.
  final List<String> routes;
}

abstract interface class TransitStopFinder {
  /// Stops within [radiusMeters] of the point, nearest first. Null when the
  /// lookup could not be done (no connection, timeout, server error); an
  /// empty list means there really are none. Never throws.
  Future<List<TransitStop>?> near(
    double lat,
    double lng, {
    int radiusMeters = 500,
  });
}

/// Straight-line distance between two WGS84 points, in meters (haversine).
double distanceMeters(double lat1, double lng1, double lat2, double lng2) {
  const earthRadius = 6371008.8;
  double rad(double d) => d * math.pi / 180;
  final dLat = rad(lat2 - lat1);
  final dLng = rad(lng2 - lng1);
  final a =
      math.pow(math.sin(dLat / 2), 2) +
      math.cos(rad(lat1)) *
          math.cos(rad(lat2)) *
          math.pow(math.sin(dLng / 2), 2);
  return 2 * earthRadius * math.asin(math.min(1, math.sqrt(a)));
}
