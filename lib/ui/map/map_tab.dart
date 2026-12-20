import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/transit.dart';
import 'map_places.dart';
import 'map_places_cubit.dart';
import 'map_screen.dart';

/// The Map tab: [MapScreen] fed with [places] plus real nearby bus stops from
/// the app's [TransitStopFinder].
class MapTab extends StatelessWidget {
  const MapTab({super.key, this.places = sampleMapPlaces, this.liveMap = true});

  final List<MapPlace> places;
  final bool liveMap;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (c) =>
        MapPlacesCubit(base: places, finder: c.read<TransitStopFinder>()),
    child: BlocBuilder<MapPlacesCubit, MapPlacesState>(
      builder: (context, state) =>
          MapScreen(places: state.places, liveMap: liveMap),
    ),
  );
}
