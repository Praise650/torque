import 'package:flutter_test/flutter_test.dart';
import 'package:torque/data/seed.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';

import 'test_db.dart';

void main() {
  late var env = openTestRepos();
  final data = SampleData();

  setUp(() async {
    env = openTestRepos();
    await seedIfEmpty(env.repos, data: data);
  });
  tearDown(() => env.db.close());

  test('seed is idempotent', () async {
    expect(await seedIfEmpty(env.repos, data: data), isFalse);
    expect((await env.repos.vehicles.watchAll().first).length, 2);
  });

  test('user round-trips including reminder settings', () async {
    await env.repos.users.save(data.user.copyWith(
      unitSystem: UnitSystem.metric,
      reminders: const ReminderSettings(leadDistanceMiles: 500, leadTime: Duration(days: 14), quietHoursStartMinute: 1320),
    ));
    final u = (await env.repos.users.watch().first)!;
    expect(u.unitSystem, UnitSystem.metric);
    expect(u.reminders.leadDistanceMiles, 500);
    expect(u.reminders.leadTime, const Duration(days: 14));
    expect(u.reminders.quietHoursStartMinute, 1320);
    expect(u.reminders.quietHoursEndMinute, isNull);
  });

  test('vehicle round-trips with specs, mods, templates and history, in order', () async {
    final vs = await env.repos.vehicles.watchAll().first;
    expect(vs.map((v) => v.id), ['v-mx5', 'v-ioniq5']);
    final mx5 = vs.first;
    expect(mx5.specs.oilSpec, '0W-20');
    expect(mx5.powertrain, Powertrain.gas);
    expect(mx5.mods.single.scheduleAdditions.single.key, 'pad-check');
    expect(mx5.odometerHistory.length, 2);
    expect(mx5.odometerHistory.first.miles, 38000);
  });

  test('re-upserting a vehicle keeps its position', () async {
    final vs = await env.repos.vehicles.watchAll().first;
    await env.repos.vehicles.upsert(vs.first.copyWith(odometerMiles: 50000));
    final after = await env.repos.vehicles.watchAll().first;
    expect(after.map((v) => v.id), ['v-mx5', 'v-ioniq5']);
    expect(after.first.odometerMiles, 50000);
  });

  test('recordOdometer updates the vehicle and appends a reading', () async {
    final at = DateTime(2026, 10, 9);
    await env.repos.vehicles.recordOdometer('v-mx5', miles: 41500, source: OdometerSource.manual, at: at);
    final v = (await env.repos.vehicles.watchAll().first).first;
    expect(v.odometerMiles, 41500);
    expect(v.odometerSource, OdometerSource.manual);
    expect(v.odometerHistory.last.miles, 41500);
    expect(v.odometerHistory.length, 3);
  });

  test('deleting a vehicle cascades to items, mods and recalls', () async {
    await env.repos.vehicles.delete('v-mx5');
    expect(await env.repos.services.watchItems('v-mx5').first, isEmpty);
    expect(await env.repos.recalls.watch('v-mx5').first, isEmpty);
    expect(await env.db.select(env.db.mods).get(), isEmpty);
  });

  test('service items keep part requirements and intervals', () async {
    final items = await env.repos.services.watchItems('v-mx5').first;
    final oil = items.firstWhere((i) => i.category == ServiceCategory.oil);
    expect(oil.parts.map((p) => p.partId), ['p-oil', 'p-oil-filter']);
    expect(oil.distanceIntervalMiles, 5000);
    expect(oil.timeInterval, const Duration(days: 180));
    expect(oil.guideId, 'g-oil');
  });

  test('logService resets the item, consumes parts and stores history', () async {
    final entry = ServiceLogEntry(
      id: 'l1',
      vehicleId: 'v-mx5',
      date: data.today,
      mileage: 41200,
      serviceItemIds: [data.mx5Schedule.firstWhere((i) => i.category == ServiceCategory.oil).id],
      costCents: 4200,
      shop: null,
      receiptPaths: const ['r.jpg'],
    );
    final depleted = await env.repos.services.logService(entry);
    expect(depleted.map((p) => p.id), ['p-oil']);

    final shelf = await env.repos.parts.watchAll().first;
    expect(shelf.firstWhere((p) => p.id == 'p-oil').quantity, 0);

    final oil = (await env.repos.services.watchItems('v-mx5').first)
        .firstWhere((i) => i.category == ServiceCategory.oil);
    expect(oil.lastDoneMileage, 41200);

    final log = await env.repos.services.watchLog('v-mx5').first;
    expect(log.single.costCents, 4200);
    expect(log.single.isDiy, isTrue);
    expect(log.single.receiptPaths, ['r.jpg']);
    expect(log.single.serviceItemIds, [oil.id]);
  });

  test('log history survives deleting the schedule item', () async {
    final id = data.mx5Schedule.first.id;
    await env.repos.services.logService(ServiceLogEntry(
      id: 'l1', vehicleId: 'v-mx5', date: data.today, mileage: 41200, serviceItemIds: [id]));
    await env.repos.services.deleteItem(id);
    expect((await env.repos.services.watchLog('v-mx5').first).single.serviceItemIds, [id]);
  });

  test('parts round-trip with compatibility', () async {
    final p = (await env.repos.parts.watchAll().first).firstWhere((p) => p.id == 'p-oil');
    expect(p.compatibleVehicleIds, ['v-mx5']);
    expect(p.partNumber, 'MOB-0W20-5Q');
  });

  test('recalls are replaced per vehicle', () async {
    expect((await env.repos.recalls.watch('v-mx5').first).single.campaignId, '24V-118');
    await env.repos.recalls.replaceForVehicle('v-mx5', const []);
    expect(await env.repos.recalls.watch('v-mx5').first, isEmpty);
  });

  test('guide round-trips steps, torque specs, tools and fitment', () async {
    final g = (await env.repos.guides.get('g-oil'))!;
    expect(g.steps.length, 4);
    expect(g.torqueSpecs.first.label, 'Drain plug');
    expect(g.torqueSpecs.first.newtonMetres, 39);
    expect(g.tools, contains('Torque wrench'));
    expect(g.fits('v-mx5'), isTrue);
    expect(g.duration, const Duration(minutes: 45));
    expect(await env.repos.guides.get('nope'), isNull);
  });

  test('watch streams re-emit on change', () async {
    final stream = env.repos.parts.watchAll();
    final expectation = expectLater(
      stream.map((ps) => ps.firstWhere((p) => p.id == 'p-cabin').quantity),
      emitsInOrder([1, 5]),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    final cabin = (await env.repos.parts.watchAll().first).firstWhere((p) => p.id == 'p-cabin');
    await env.repos.parts.upsert(cabin.copyWith(quantity: 5));
    await expectation;
  });
}
