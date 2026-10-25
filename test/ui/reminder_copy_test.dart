import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/units.dart';
import 'package:torque/ui/reminder_copy.dart';

void main() {
  final now = DateTime(2026, 10, 8, 12);
  const imperial = Units(UnitSystem.imperial);
  const metric = Units(UnitSystem.metric);
  const settings = ReminderSettings();

  final vehicle = Vehicle(
    id: 'v1',
    vin: 'JM1NDAM75K0301842',
    year: 2019,
    make: 'Mazda',
    model: 'MX-5',
    powertrain: Powertrain.gas,
    odometerMiles: 10000,
  );

  ServiceItem item({int? distance, Duration? time, int lastMiles = 0, DateTime? lastDate, List<PartRequirement> parts = const []}) =>
      ServiceItem(
        id: 'oil',
        vehicleId: 'v1',
        name: 'Engine oil',
        distanceIntervalMiles: distance,
        timeInterval: time,
        lastDoneMileage: lastMiles,
        lastDoneDate: lastDate ?? DateTime(2026, 6, 1),
        parts: parts,
      );

  List<PlannedReminder> plan(ServiceItem i, {List<Part> shelf = const []}) => planReminders(
        items: [i],
        vehiclesById: {'v1': vehicle},
        shelf: shelf,
        settings: settings,
        now: now,
      );

  ReminderText copy(PlannedReminder r, {Units units = imperial}) => reminderCopy(r, units: units, settings: settings);

  test('due soon now: exact remaining amounts', () {
    final r = plan(item(distance: 5000, time: const Duration(days: 180), lastMiles: 5800, lastDate: DateTime(2026, 4, 25))).first;
    final c = copy(r);
    expect(c.title, 'Engine oil due in 800 mi or 14 days');
    expect(c.body, 'MX-5 · Due soon.');
  });

  test('due soon, projected: names the threshold crossed', () {
    final byTime = plan(item(time: const Duration(days: 180))).first;
    expect(copy(byTime).title, 'Engine oil due in 30 days');

    final history = [OdometerReading(DateTime(2026, 8, 9), 9000), OdometerReading(now, 10000)];
    final fast = Vehicle(
      id: 'v1', vin: 'JM1NDAM75K0301842', year: 2019, make: 'Mazda', model: 'MX-5',
      powertrain: Powertrain.gas, odometerMiles: 10000, odometerHistory: history,
    );
    final byDistance = planReminders(
      items: [item(distance: 5000, lastMiles: 7000)],
      vehiclesById: {'v1': fast},
      shelf: const [],
      settings: settings,
      now: now,
    ).firstWhere((r) => r.kind == ReminderKind.dueSoon);
    expect(copy(byDistance).title, 'Engine oil due in 1,000 mi');
    expect(copy(byDistance, units: metric).title, 'Engine oil due in 1,609 km');
  });

  test('overdue: now, and projected', () {
    final now_ = plan(item(time: const Duration(days: 100))).single;
    expect(copy(now_).title, 'Engine oil is overdue');
    expect(copy(now_).body, 'MX-5 · Overdue 29 days.');

    final later = plan(item(time: const Duration(days: 180))).last;
    expect(later.kind, ReminderKind.overdue);
    expect(copy(later).body, 'MX-5 · Interval reached.');
  });

  test('overdue by distance reads in the user\'s units', () {
    final r = plan(item(distance: 5000, lastMiles: 4000)).single;
    expect(copy(r).body, 'MX-5 · Overdue 1,000 mi.');
    expect(copy(r, units: metric).body, 'MX-5 · Overdue 1,609 km.');
  });

  group('parts', () {
    const filter = Part(id: 'p', name: 'Oil filter', quantity: 0);
    final needs = item(time: const Duration(days: 100), parts: const [PartRequirement('p'), PartRequirement('q')]);

    test('on the shelf', () {
      final shelf = [filter.copyWith(quantity: 2), const Part(id: 'q', name: 'Oil', quantity: 1)];
      expect(copy(plan(needs, shelf: shelf).single).body, 'MX-5 · Overdue 29 days. Parts are on your shelf.');
    });

    test('short, counted', () {
      expect(copy(plan(needs, shelf: [filter]).single).body, 'MX-5 · Overdue 29 days. 2 parts short.');
      expect(
        copy(plan(item(time: const Duration(days: 100), parts: const [PartRequirement('p')]), shelf: [filter]).single).body,
        'MX-5 · Overdue 29 days. 1 part short.',
      );
    });

    test('an item that needs no parts says nothing about them', () {
      expect(copy(plan(item(time: const Duration(days: 100))).single).body, 'MX-5 · Overdue 29 days.');
    });
  });
}
