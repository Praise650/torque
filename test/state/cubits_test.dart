import 'package:flutter_test/flutter_test.dart';
import 'package:torque/data/repositories/repositories.dart';
import 'package:torque/data/seed.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/state/garage_cubit.dart';
import 'package:torque/state/parts_cubit.dart';
import 'package:torque/state/schedule_cubit.dart';
import 'package:torque/state/user_cubit.dart';

import '../data/test_db.dart';

void main() {
  final data = SampleData();
  late Repositories repos;
  late UserCubit user;
  late GarageCubit garage;
  late ScheduleCubit schedule;
  late PartsCubit parts;
  late dynamic db;

  DateTime now() => data.today;

  setUp(() async {
    final env = openTestRepos();
    db = env.db;
    repos = env.repos;
    await seedIfEmpty(repos, data: data);
    user = UserCubit(repos.users);
    garage = GarageCubit(
      vehicles: repos.vehicles,
      recalls: repos.recalls,
      services: repos.services,
      now: now,
    );
    schedule = ScheduleCubit(
      services: repos.services,
      parts: repos.parts,
      garage: garage,
      user: user,
      now: now,
    );
    parts = PartsCubit(
      parts: repos.parts,
      services: repos.services,
      vehicles: repos.vehicles,
      user: user,
      now: now,
    );
  });

  tearDown(() async {
    await schedule.close();
    await parts.close();
    await garage.close();
    await user.close();
    await db.close();
  });

  Future<S> settle<S>(dynamic cubit, bool Function(S) ready) async {
    // Check and subscribe synchronously so no emission can slip between.
    final current = cubit.state as S;
    if (ready(current)) return current;
    return (cubit.stream as Stream<S>).firstWhere(ready);
  }

  test('user cubit loads the seeded user and updates units', () async {
    final s = await settle<UserState>(user, (s) => s.loaded);
    expect(s.user!.name, isNotEmpty);
    expect(s.unitSystem, UnitSystem.imperial);

    await user.setUnitSystem(UnitSystem.metric);
    final next = await settle<UserState>(user, (s) => s.unitSystem == UnitSystem.metric);
    expect(next.unitSystem, UnitSystem.metric);
  });

  test('garage selects the first vehicle and its open recall', () async {
    final s = await settle<GarageState>(garage, (s) => s.loaded && s.recalls.isNotEmpty);
    expect(s.selected!.id, 'v-mx5');
    expect(s.openRecalls.single.campaignId, '24V-118');
  });

  test('selecting another vehicle swaps recalls', () async {
    await settle<GarageState>(garage, (s) => s.loaded);
    garage.select('v-ioniq5');
    final s = await settle<GarageState>(garage, (s) => s.selectedId == 'v-ioniq5');
    expect(s.selected!.isEv, isTrue);
    expect(s.openRecalls, isEmpty);
  });

  test('selecting an unknown vehicle is ignored', () async {
    await settle<GarageState>(garage, (s) => s.loaded);
    garage.select('nope');
    expect(garage.state.selectedId, 'v-mx5');
  });

  test('schedule groups the overdue oil change first, with parts short', () async {
    final s = await settle<ScheduleState>(schedule, (s) => s.entries.isNotEmpty);
    final first = s.entries.first;
    expect(first.item.category, ServiceCategory.oil);
    expect(first.status.status, ServiceStatus.overdue);
    expect(first.parts.onHand, isFalse);
    expect(s.overdue, hasLength(1));
    expect(s.nextUp().first, first);
    expect(s.entries.map((e) => e.item.vehicleId).toSet(), {'v-mx5'});
  });

  test('schedule follows the selected vehicle', () async {
    await settle<ScheduleState>(schedule, (s) => s.entries.isNotEmpty);
    garage.select('v-ioniq5');
    final s = await settle<ScheduleState>(
      schedule,
      (s) => s.entries.isNotEmpty && s.entries.first.item.vehicleId == 'v-ioniq5',
    );
    expect(s.entries.any((e) => e.item.category == ServiceCategory.oil), isFalse);
  });

  group('logService verification backstop', () {
    test('blocked entries are refused and nothing is saved', () async {
      final s = await settle<ScheduleState>(
        schedule,
        (s) => s.entries.isNotEmpty,
      );
      final oil = s.entries.first.item;
      await expectLater(
        schedule.logService([oil.id], mileage: 9999999),
        throwsA(isA<VerificationException>()),
      );
      await expectLater(
        schedule.logService(const [], mileage: 41300),
        throwsA(isA<VerificationException>()),
      );
      expect(schedule.state.history, isEmpty);
    });

    test('warnings are refused until acknowledged', () async {
      final s = await settle<ScheduleState>(
        schedule,
        (s) => s.entries.isNotEmpty,
      );
      final oil = s.entries.first.item;
      // Below the vehicle's current 41,200.
      await expectLater(
        schedule.logService([oil.id], mileage: 39000),
        throwsA(
          isA<VerificationException>().having(
            (e) => e.findings.blocked,
            'blocked',
            isFalse,
          ),
        ),
      );
      await schedule.logService(
        [oil.id],
        mileage: 39000,
        acknowledgedWarnings: true,
      );
      final after = await settle<ScheduleState>(
        schedule,
        (s) => s.history.isNotEmpty,
      );
      expect(after.history.single.mileage, 39000);
      // A lower reading must not drag the odometer down.
      expect(garage.state.selected!.odometerMiles, 41200);
    });
  });

  test('logging a service updates schedule, history, shelf and restock', () async {
    final before = await settle<ScheduleState>(schedule, (s) => s.entries.isNotEmpty);
    final oil = before.entries.first.item;

    final depleted = await schedule.logService([oil.id], mileage: 41300, shop: null, costCents: 5000);
    expect(depleted.map((p) => p.id), ['p-oil']);

    final after = await settle<ScheduleState>(
      schedule,
      (s) => s.history.isNotEmpty && s.overdue.isEmpty,
    );
    expect(after.history.single.mileage, 41300);
    expect(after.entries.firstWhere((e) => e.item.id == oil.id).status.status, ServiceStatus.ok);

    // Logging at a higher mileage also raised the odometer.
    final g = await settle<GarageState>(garage, (s) => s.selected?.odometerMiles == 41300);
    expect(g.selected!.odometerMiles, 41300);
  });

  test('parts cubit reports restock and reservations', () async {
    final s = await settle<PartsState>(parts, (s) => s.loaded && s.shelf.isNotEmpty);
    expect(s.needsRestock.map((p) => p.id), ['p-oil-filter']);
    expect(s.reservedFor('p-oil'), 1);
    expect(s.reservedFor('p-cabin'), 0);
  });

  test('adjusting stock clears the restock flag; clamps at zero', () async {
    await settle<PartsState>(parts, (s) => s.needsRestock.isNotEmpty);
    await parts.adjust('p-oil-filter', 2);
    final s = await settle<PartsState>(parts, (s) => s.needsRestock.isEmpty);
    expect(s.shelf.firstWhere((p) => p.id == 'p-oil-filter').quantity, 2);

    await parts.adjust('p-oil-filter', -10);
    final z = await settle<PartsState>(parts, (s) => s.needsRestock.isNotEmpty);
    expect(z.shelf.firstWhere((p) => p.id == 'p-oil-filter').quantity, 0);
  });

  test('adding a vehicle creates its default schedule and selects it', () async {
    await settle<GarageState>(garage, (s) => s.loaded);
    final tesla = Vehicle(
      id: 'v-new',
      vin: 'X',
      year: 2022,
      make: 'Tesla',
      model: 'Model 3',
      powertrain: Powertrain.ev,
      odometerMiles: 9000,
    );
    await garage.addVehicle(tesla);
    final g = await settle<GarageState>(garage, (s) => s.selectedId == 'v-new');
    expect(g.vehicles, hasLength(3));

    final items = await repos.services.watchItems('v-new').first;
    expect(items, isNotEmpty);
    expect(items.any((i) => i.category == ServiceCategory.oil), isFalse);
  });
}
