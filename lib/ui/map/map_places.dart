import 'package:equatable/equatable.dart';

enum PlaceKind { service, dealer, busStop, evCharging }

extension PlaceKindLabel on PlaceKind {
  String get chipLabel => switch (this) {
    PlaceKind.service => 'Service',
    PlaceKind.dealer => 'Dealers',
    PlaceKind.busStop => 'Bus stops',
    PlaceKind.evCharging => 'EV charging',
  };
}

/// "Getting home after drop-off" hint shown under a shop.
class TransitHint extends Equatable {
  const TransitHint({
    required this.stopId,
    this.route,
    required this.stopName,
    required this.walkMeters,
    this.everyMinutes,
  });

  /// The bus-stop [MapPlace] this hint points at.
  final String stopId;

  /// Route number(s), e.g. "14" or "14, 6"; null when unknown.
  final String? route;
  final String stopName;

  /// Straight-line distance, rounded; a walk is a bit longer.
  final int walkMeters;

  /// Null when no timetable is available (OpenStreetMap has none).
  final int? everyMinutes;

  /// Short text for the round badge: the first route if it fits, else a dot.
  String get badge {
    final first = route?.split(',').first.trim() ?? '';
    return first.isNotEmpty && first.length <= 3 ? first : '•';
  }

  /// "Elm & 3rd stop · 180 m walk · Bus 14 every 12 min", leaving out unknowns.
  String get summary =>
      '$stopName stop · $walkMeters m walk'
      "${route == null ? '' : ' · Bus $route'}"
      "${everyMinutes == null ? '' : ' every $everyMinutes min'}";

  @override
  List<Object?> get props => [
    stopId,
    route,
    stopName,
    walkMeters,
    everyMinutes,
  ];
}

/// A pin on the map at [lat]/[lng] (WGS84 degrees).
class MapPlace extends Equatable {
  const MapPlace({
    required this.id,
    required this.kind,
    required this.name,
    required this.markerLabel,
    required this.subtitle,
    required this.lat,
    required this.lng,
    this.openNote,
    this.chips = const [],
    this.transit,
    this.nextSlot,
  });

  final String id;
  final PlaceKind kind;
  final String name;

  /// Text on the map pill (or the route number for a bus stop).
  final String markerLabel;
  final String subtitle;
  final double lat;
  final double lng;
  final String? openNote;
  final List<String> chips;
  final TransitHint? transit;

  /// Shown on the primary button after "Book".
  final String? nextSlot;

  bool get isBookable => nextSlot != null;

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    return q.isEmpty ||
        name.toLowerCase().contains(q) ||
        subtitle.toLowerCase().contains(q);
  }

  @override
  List<Object?> get props => [
    id,
    kind,
    name,
    markerLabel,
    subtitle,
    lat,
    lng,
    openNote,
    chips,
    transit,
    nextSlot,
  ];
}

/// Sample places from the design mock (all fictional, placed in Portland, OR
/// so the sample map has somewhere real to show).
const sampleMapPlaces = [
  MapPlace(
    id: 'apex',
    kind: PlaceKind.service,
    name: 'Apex Auto Service',
    markerLabel: 'Apex Auto · 4.8',
    subtitle: 'Independent · Japanese specialist · 1.2 mi',
    lat: 45.5205,
    lng: -122.6850,
    openNote: 'Open til 6',
    chips: ['Brake fluid \$89', 'Next slot Thu 8:00'],
    nextSlot: 'Thu 8:00',
    transit: TransitHint(
      stopId: 'bus-14',
      route: '14',
      stopName: 'Elm & 3rd',
      walkMeters: 180,
      everyMinutes: 12,
    ),
  ),
  MapPlace(
    id: 'mazda',
    kind: PlaceKind.dealer,
    name: 'Mazda dealer',
    markerLabel: 'Mazda dealer',
    subtitle: 'Franchise dealer · Recalls and warranty · 3.4 mi',
    lat: 45.5050,
    lng: -122.6500,
    openNote: 'Open til 7',
    chips: ['Recall check free'],
    nextSlot: 'Fri 9:30',
  ),
  MapPlace(
    id: 'bus-14',
    kind: PlaceKind.busStop,
    name: 'Elm & 3rd',
    markerLabel: '14',
    subtitle: 'Bus 14 · every 12 min · 180 m from Apex Auto',
    lat: 45.5215,
    lng: -122.6820,
  ),
  MapPlace(
    id: 'ev-1',
    kind: PlaceKind.evCharging,
    name: 'Riverside Chargers',
    markerLabel: 'EV · 4 free',
    subtitle: 'DC fast · 150 kW · 2.1 mi',
    lat: 45.5120,
    lng: -122.6700,
    openNote: 'Open 24 h',
  ),
];
