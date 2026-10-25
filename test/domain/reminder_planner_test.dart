import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';

void main() {
  final now = DateTime(2026, 10, 8, 12, 0);

  Vehicle vehicle({int miles = 10000, List<OdometerReading> history = const []}) => Vehicle(
        id: 'v1',
        vin: 'JM1NDAM75K0301842',
        year: 2019,
        make: 'Mazda',
        model: 'MX-5',
        powertrain: Powertrain.gas,
        odometerMiles: miles,
        odometerHistory: history,
      );

  ServiceItem item({
    String id = 'oil',
    int? distance,
    Duration? time,
    int lastMiles = 0,
    DateTime? lastDate,
    List<PartRequirement> parts = const [],
  }) =>
      ServiceItem(
        id: id,
        vehicleId: 'v1',
        name: 'Engine oil',
        distanceIntervalMiles: distance,
        timeInterval: time,
        lastDoneMileage: lastMiles,
        lastDoneDate: lastDate ?? DateTime(2026, 6, 1),
        parts: parts,
      );

  List<PlannedReminder> plan(
    List<ServiceItem> items, {
    Vehicle? v,
    List<Part> shelf = const [],
    ReminderSettings settings = const ReminderSettings(),
    DateTime? at,
    Set<String> sent = const {},
  }) =>
      planReminders(
        items: items,
        vehiclesById: {'v1': v ?? vehicle()},
        shelf: shelf,
        settings: settings,
        now: at ?? now,
        alreadySent: sent,
      );

  group('time-based items', () {
    // Last done Jun 1 + 180 days = due Nov 28. Lead 30 days = soon from Oct 29.
    final ok = item(time: const Duration(days: 180));

    test('not yet due: projects "due soon" and "overdue" for 9:00 on their days', () {
      final r = plan([ok]);
      expect(r.map((e) => e.kind), [ReminderKind.dueSoon, ReminderKind.overdue]);
      expect(r[0].when, DateTime(2026, 10, 29, 9));
      expect(r[0].basis, DueBasis.time);
      expect(r[0].current, isFalse);
      expect(r[1].when, DateTime(2026, 11, 29, 9)); // the day after it falls due
    });

    test('already due soon: one now, plus the projected overdue', () {
      final r = plan([item(time: const Duration(days: 180), lastDate: DateTime(2026, 4, 25))]); // due Oct 22
      expect(r.map((e) => (e.kind, e.current)), [(ReminderKind.dueSoon, true), (ReminderKind.overdue, false)]);
      expect(r.first.when, now);
      expect(r.first.status.remainingDays, 14);
      expect(r.last.when, DateTime(2026, 10, 23, 9));
    });

    test('already overdue: one overdue now and no due-soon', () {
      final r = plan([item(time: const Duration(days: 100), lastDate: DateTime(2026, 6, 1))]); // due Sep 9
      expect(r, hasLength(1));
      expect(r.single.kind, ReminderKind.overdue);
      expect(r.single.current, isTrue);
      expect(r.single.when, now);
      expect(r.single.status.status, ServiceStatus.overdue);
    });

    test('exactly zero remaining is "due soon", not overdue (matches the status rule)', () {
      final r = plan([item(time: const Duration(days: 129), lastDate: DateTime(2026, 6, 1))]); // due Oct 8
      expect(r.first.kind, ReminderKind.dueSoon);
      expect(r.first.current, isTrue);
      expect(r.last.when, DateTime(2026, 10, 9, 9));
    });
  });

  group('distance-based items', () {
    // 9,000 -> 10,000 miles over 60 days.
    final history = [OdometerReading(DateTime(2026, 8, 9), 9000), OdometerReading(now, 10000)];
    final pace = averageMilesPerMonth(history)!; // ~507 mi/month

    test('projects the lead crossing from driving pace', () {
      // 3,000 used of 5,000: 2,000 left, 1,000 until the lead.
      final r = plan([item(distance: 5000, lastMiles: 7000)], v: vehicle(history: history));
      final soon = r.firstWhere((e) => e.kind == ReminderKind.dueSoon);
      final days = (1000 / pace * 30.4375).ceil();
      expect(soon.when, DateTime(2026, 10, 8 + days, 9));
      expect(soon.basis, DueBasis.distance);
      final overdue = r.firstWhere((e) => e.kind == ReminderKind.overdue);
      expect(overdue.when.isAfter(soon.when), isTrue);
    });

    test('without a driving pace there is nothing to project', () {
      expect(plan([item(distance: 5000, lastMiles: 7000)]), isEmpty);
    });

    test('already within the lead distance reminds now', () {
      final r = plan([item(distance: 5000, lastMiles: 5800)]); // 4,200 used, 800 left
      expect(r.single.kind, ReminderKind.dueSoon);
      expect(r.single.current, isTrue);
      expect(r.single.status.remainingMiles, 800);
    });

    test('passed its distance interval: overdue now', () {
      final r = plan([item(distance: 5000, lastMiles: 4000)]);
      expect(r.single.kind, ReminderKind.overdue);
      expect(r.single.status.remainingMiles, -1000);
    });
  });

  group('both intervals', () {
    test('time can come first', () {
      final history = [OdometerReading(DateTime(2026, 8, 9), 9900), OdometerReading(now, 10000)];
      final r = plan(
        [item(distance: 50000, time: const Duration(days: 180), lastMiles: 9000)],
        v: vehicle(history: history),
      );
      expect(r.first.basis, DueBasis.time);
      expect(r.first.when, DateTime(2026, 10, 29, 9));
    });
  });

  group('suppression', () {
    final due = item(time: const Duration(days: 100)); // overdue

    test('push notifications off: nothing', () {
      expect(plan([due], settings: const ReminderSettings(pushEnabled: false)), isEmpty);
    });

    test('a reminder already sent is skipped', () {
      final key = reminderKey(due, ReminderKind.overdue);
      expect(plan([due], sent: {key}), isEmpty);
    });

    test('logging the service starts a new round', () {
      final key = reminderKey(due, ReminderKind.overdue);
      final done = item(time: const Duration(days: 100), lastDate: DateTime(2026, 10, 8), lastMiles: 10000);
      expect(reminderKey(done, ReminderKind.overdue), isNot(key));
      // Not due again yet, so only projections remain, and they are not blocked.
      final r = plan([done], sent: {key});
      expect(r.map((e) => e.kind), [ReminderKind.dueSoon, ReminderKind.overdue]);
      expect(r.every((e) => !e.current), isTrue);
    });

    test('unknown vehicle is ignored', () {
      final stray = ServiceItem(
        id: 'x',
        vehicleId: 'gone',
        name: 'X',
        timeInterval: const Duration(days: 10),
        lastDoneMileage: 0,
        lastDoneDate: DateTime(2026, 1, 1),
      );
      expect(plan([stray]), isEmpty);
    });
  });

  group('quiet hours', () {
    const night = ReminderSettings(quietHoursStartMinute: 22 * 60, quietHoursEndMinute: 7 * 60);

    test('applyQuietHours across midnight', () {
      DateTime q(DateTime t) => applyQuietHours(t, startMinute: 22 * 60, endMinute: 7 * 60);
      expect(q(DateTime(2026, 10, 8, 23, 30)), DateTime(2026, 10, 9, 7)); // evening: ends tomorrow
      expect(q(DateTime(2026, 10, 8, 3, 0)), DateTime(2026, 10, 8, 7)); // small hours: ends today
      expect(q(DateTime(2026, 10, 8, 7, 0)), DateTime(2026, 10, 8, 7)); // end is exclusive
      expect(q(DateTime(2026, 10, 8, 21, 59)), DateTime(2026, 10, 8, 21, 59));
      expect(q(DateTime(2026, 10, 8, 22, 0)), DateTime(2026, 10, 9, 7)); // start is inclusive
      expect(q(DateTime(2026, 12, 31, 23, 0)), DateTime(2027, 1, 1, 7)); // year rollover
    });

    test('applyQuietHours within one day, and no quiet hours', () {
      DateTime q(DateTime t) => applyQuietHours(t, startMinute: 13 * 60, endMinute: 15 * 60);
      expect(q(DateTime(2026, 10, 8, 14, 0)), DateTime(2026, 10, 8, 15));
      expect(q(DateTime(2026, 10, 8, 12, 0)), DateTime(2026, 10, 8, 12));
      final t = DateTime(2026, 10, 8, 3);
      expect(applyQuietHours(t), t);
      expect(applyQuietHours(t, startMinute: 600, endMinute: 600), t);
    });

    test('an immediate reminder at night waits for morning', () {
      final r = plan([item(time: const Duration(days: 100))], settings: night, at: DateTime(2026, 10, 8, 23, 30));
      expect(r.single.when, DateTime(2026, 10, 9, 7));
    });

    test('a projected 9:00 reminder inside quiet hours moves to the end', () {
      const morning = ReminderSettings(quietHoursStartMinute: 8 * 60, quietHoursEndMinute: 10 * 60);
      final r = plan([item(time: const Duration(days: 180))], settings: morning);
      expect(r.first.when, DateTime(2026, 10, 29, 10));
    });
  });

  test('parts availability travels with the reminder', () {
    const filter = Part(id: 'p', name: 'Oil filter', quantity: 0);
    final due = item(time: const Duration(days: 100), parts: const [PartRequirement('p')]);
    expect(plan([due], shelf: const [filter]).single.parts.short.single.partId, 'p');
    expect(plan([due], shelf: [filter.copyWith(quantity: 2)]).single.parts.onHand, isTrue);
  });

  test('soonest first across items', () {
    final late = item(id: 'a', time: const Duration(days: 300));
    final early = item(id: 'b', time: const Duration(days: 150), lastDate: DateTime(2026, 5, 1));
    final r = plan([late, early]);
    expect(r.map((e) => e.when).toList(), [...r.map((e) => e.when)]..sort());
    expect(r.first.item.id, 'b');
  });
}
