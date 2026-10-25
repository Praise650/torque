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
    required this.route,
    required this.stopName,
    required this.walkMeters,
    required this.everyMinutes,
  });

  /// The bus-stop [MapPlace] this hint points at.
  final String stopId;
  final String route;
  final String stopName;
  final int walkMeters;
  final int everyMinutes;

  @override
  List<Object?> get props => [
    stopId,
    route,
    stopName,
    walkMeters,
    everyMinutes,
  ];
}

/// A pin on the map. [dx]/[dy] are 0..1 positions inside the visible map area
/// until a real map SDK supplies coordinates.
class MapPlace extends Equatable {
  const MapPlace({
    required this.id,
    required this.kind,
    required this.name,
    required this.markerLabel,
    required this.subtitle,
    required this.dx,
    required this.dy,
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
  final double dx;
  final double dy;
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
    dx,
    dy,
    openNote,
    chips,
    transit,
    nextSlot,
  ];
}

/// Sample places from the design mock (all fictional).
const sampleMapPlaces = [
  MapPlace(
    id: 'apex',
    kind: PlaceKind.service,
    name: 'Apex Auto Service',
    markerLabel: 'Apex Auto · 4.8',
    subtitle: 'Independent · Japanese specialist · 1.2 mi',
    dx: .22,
    dy: .36,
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
    dx: .62,
    dy: .63,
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
    dx: .76,
    dy: .44,
  ),
  MapPlace(
    id: 'ev-1',
    kind: PlaceKind.evCharging,
    name: 'Riverside Chargers',
    markerLabel: 'EV · 4 free',
    subtitle: 'DC fast · 150 kW · 2.1 mi',
    dx: .38,
    dy: .78,
    openNote: 'Open 24 h',
  ),
];
