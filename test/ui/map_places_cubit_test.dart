import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/ui/map/map_places.dart';
import 'package:torque/ui/map/map_places_cubit.dart';

class FakeFinder implements TransitStopFinder {
  FakeFinder(this.answer);
  final List<TransitStop>? Function(double lat, double lng) answer;
  final asked = <(double, double)>[];

  @override
  Future<List<TransitStop>?> near(double lat, double lng, {int radiusMeters = 500}) async {
    asked.add((lat, lng));
    return answer(lat, lng);
  }
}

const shop = MapPlace(
  id: 'shop', kind: PlaceKind.service, name: 'Shop', markerLabel: 'Shop',
  subtitle: 's', lat: 45.5, lng: -122.6, nextSlot: 'Thu 8:00',
);
const sampleStop = MapPlace(
  id: 'sample-stop', kind: PlaceKind.busStop, name: 'Fake', markerLabel: '9',
  subtitle: 's', lat: 45.5, lng: -122.6,
);

void main() {
  test('starts without sample stops, then adds real ones and a hint', () async {
    final finder = FakeFinder((_, _) => const [
      TransitStop(id: 'osm-1', name: 'Elm & 3rd', lat: 45.5018, lng: -122.6, routes: ['14', '6']),
      TransitStop(id: 'osm-2', name: 'Oak', lat: 45.503, lng: -122.6),
    ]);
    final cubit = MapPlacesCubit(base: [shop, sampleStop], finder: finder);
    expect(cubit.state.loading, isTrue);
    expect(cubit.state.places.map((p) => p.id), ['shop']);

    await cubit.stream.firstWhere((s) => !s.loading);
    final places = cubit.state.places;
    expect(places.map((p) => p.id), ['shop', 'osm-1', 'osm-2']);
    final hint = places.first.transit!;
    expect(hint.stopId, 'osm-1');
    expect(hint.route, '14, 6');
    expect(hint.walkMeters, 200);
    expect(hint.everyMinutes, isNull);
    expect(hint.summary, 'Elm & 3rd stop · 200 m walk · Bus 14, 6');
    expect(places[1].markerLabel, '14');
    expect(places[2].markerLabel, '•');
    expect(places.first.nextSlot, 'Thu 8:00'); // everything else carried over
    expect(finder.asked, [(45.5, -122.6)]); // the sample stop is not looked up
  });

  test('a failed or empty lookup leaves the shop without transit', () async {
    for (final answer in <List<TransitStop>?>[null, const []]) {
      final cubit = MapPlacesCubit(base: [shop], finder: FakeFinder((_, _) => answer));
      await cubit.stream.firstWhere((s) => !s.loading);
      expect(cubit.state.places, [shop]);
    }
  });

  test('stops shared by two shops appear once', () async {
    const other = MapPlace(
      id: 'other', kind: PlaceKind.dealer, name: 'Other', markerLabel: 'O',
      subtitle: 's', lat: 45.501, lng: -122.6,
    );
    final finder = FakeFinder((_, _) => const [
      TransitStop(id: 'osm-1', name: 'Elm', lat: 45.5005, lng: -122.6),
    ]);
    final cubit = MapPlacesCubit(base: [shop, other], finder: finder);
    await cubit.stream.firstWhere((s) => !s.loading);
    expect(cubit.state.places.where((p) => p.kind == PlaceKind.busStop), hasLength(1));
    expect(cubit.state.places.where((p) => p.transit != null), hasLength(2));
  });
}
