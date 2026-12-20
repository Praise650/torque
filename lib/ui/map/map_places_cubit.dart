import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/transit.dart';
import 'map_places.dart';

class MapPlacesState extends Equatable {
  const MapPlacesState({required this.places, this.loading = false});

  final List<MapPlace> places;

  /// Transit stops are still being looked up.
  final bool loading;

  @override
  List<Object?> get props => [places, loading];
}

/// Adds real nearby bus stops to the Map tab's places: each shop gets a
/// "getting home" hint pointing at its nearest stop, and the stops become pins.
///
/// Stops in [base] are ignored (they were sample data); shops, dealers and
/// chargers are kept as they are. If a lookup fails the shop simply has no
/// transit card.
class MapPlacesCubit extends Cubit<MapPlacesState> {
  MapPlacesCubit({
    required List<MapPlace> base,
    required TransitStopFinder finder,
    this.stopsPerPlace = 3,
    this.radiusMeters = 500,
  }) : _base = [
         for (final p in base)
           if (p.kind != PlaceKind.busStop) p,
       ],
       _finder = finder,
       super(
         MapPlacesState(
           places: [
             for (final p in base)
               if (p.kind != PlaceKind.busStop) p,
           ],
           loading: base.any((p) => p.kind != PlaceKind.busStop),
         ),
       ) {
    _load();
  }

  final List<MapPlace> _base;
  final TransitStopFinder _finder;
  final int stopsPerPlace;
  final int radiusMeters;

  Future<void> _load() async {
    final shops = <MapPlace>[];
    final stops = <String, MapPlace>{};
    for (final place in _base) {
      final found = await _finder.near(
        place.lat,
        place.lng,
        radiusMeters: radiusMeters,
      );
      if (isClosed) return;
      if (found == null || found.isEmpty) {
        shops.add(place);
        continue;
      }
      final nearest = found.take(stopsPerPlace).toList();
      for (final s in nearest) {
        stops.putIfAbsent(s.id, () => _stopPlace(s, near: place));
      }
      shops.add(_withHint(place, nearest.first));
    }
    emit(MapPlacesState(places: [...shops, ...stops.values]));
  }

  MapPlace _withHint(MapPlace place, TransitStop stop) => MapPlace(
    id: place.id,
    kind: place.kind,
    name: place.name,
    markerLabel: place.markerLabel,
    subtitle: place.subtitle,
    lat: place.lat,
    lng: place.lng,
    openNote: place.openNote,
    chips: place.chips,
    nextSlot: place.nextSlot,
    transit: TransitHint(
      stopId: stop.id,
      route: stop.routes.isEmpty ? null : stop.routes.take(3).join(', '),
      stopName: stop.name,
      walkMeters: _walk(place, stop),
    ),
  );

  int _walk(MapPlace place, TransitStop stop) =>
      (distanceMeters(place.lat, place.lng, stop.lat, stop.lng) / 10).round() *
      10;

  MapPlace _stopPlace(TransitStop stop, {required MapPlace near}) {
    final routes = stop.routes.isEmpty ? null : stop.routes.take(3).join(', ');
    return MapPlace(
      id: stop.id,
      kind: PlaceKind.busStop,
      name: stop.name,
      // The badge is 30 px wide: a short route number fits, anything else does not.
      markerLabel: stop.routes.isNotEmpty && stop.routes.first.length <= 3
          ? stop.routes.first
          : '•',
      subtitle:
          '${routes == null ? 'Bus stop' : 'Bus $routes'} · ${_walk(near, stop)} m from ${near.name}',
      lat: stop.lat,
      lng: stop.lng,
    );
  }
}
