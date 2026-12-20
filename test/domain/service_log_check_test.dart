import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';

void main() {
  final now = DateTime(2026, 10, 8, 12);
  const names = {
    'oil': 'Engine oil',
    'tires': 'Tire rotation',
    'brakes': 'Brake fluid',
  };

  ServiceLogEntry entry(
    String id, {
    DateTime? date,
    int mileage = 41000,
    List<String> items = const ['oil'],
    int? cost,
  }) => ServiceLogEntry(
    id: id,
    vehicleId: 'v',
    date: date ?? DateTime(2026, 10, 8),
    mileage: mileage,
    serviceItemIds: items,
    costCents: cost,
  );

  List<Finding> check(
    ServiceLogEntry e, {
    List<ServiceLogEntry> log = const [],
    int year = 2020,
  }) => checkServiceLog(
    entry: e,
    log: log,
    itemNames: names,
    vehicleYear: year,
    now: now,
  );

  List<FindingCode> codes(List<Finding> f) => [for (final x in f) x.code];

  test('an ordinary entry passes', () => expect(check(entry('a')), isEmpty));

  group('blocking', () {
    test('no items', () {
      final f = check(entry('a', items: const []));
      expect(f.single, const Finding(FindingCode.logNoItems, Severity.block));
    });

    test('a date after today, but not later today', () {
      expect(
        check(entry('a', date: DateTime(2026, 10, 9))).single.code,
        FindingCode.logInFuture,
      );
      expect(check(entry('a', date: DateTime(2026, 10, 8, 23))), isEmpty);
    });
  });

  group('date before the car existed', () {
    test('the model year can start the year before', () {
      expect(
        check(entry('a', date: DateTime(2019, 3, 1))),
        isEmpty,
      ); // a 2020 model
      final f = check(entry('a', date: DateTime(2018, 12, 31))).single;
      expect(f.code, FindingCode.logBeforeVehicle);
      expect(f.severity, Severity.warn);
    });
  });

  group('duplicates', () {
    final earlier = entry('e1', items: const ['oil', 'tires']);

    test('the same service on the same day warns, naming it', () {
      final f = check(
        entry('a', items: const ['oil', 'brakes']),
        log: [earlier],
      ).single;
      expect(f.code, FindingCode.logDuplicate);
      expect(f.items, ['Engine oil']); // only the overlap
    });

    test('a different day, different items, or the entry itself do not', () {
      expect(
        check(
          entry('a', date: DateTime(2026, 10, 7), mileage: 40900),
          log: [earlier],
        ),
        isEmpty,
      );
      expect(
        check(entry('a', items: const ['brakes']), log: [earlier]),
        isEmpty,
      );
      expect(check(earlier, log: [earlier]), isEmpty); // editing in place
    });
  });

  group('mileage order', () {
    final log = [
      entry('past', date: DateTime(2026, 6, 1), mileage: 38000),
      entry('later', date: DateTime(2026, 11, 1), mileage: 43000),
    ];

    test('between its neighbours is fine', () {
      expect(
        check(entry('a', date: DateTime(2026, 8, 1), mileage: 40000), log: log),
        isEmpty,
      );
    });

    test('below the previous entry warns', () {
      final f = check(
        entry('a', date: DateTime(2026, 8, 1), mileage: 37000),
        log: log,
      ).single;
      expect(f.code, FindingCode.logMileageBeforePrevious);
      expect(
        (f.miles, f.otherMiles, f.date),
        (37000, 38000, DateTime(2026, 6, 1)),
      );
    });

    test('above the next entry warns', () {
      final f = check(
        entry('a', date: DateTime(2026, 8, 1), mileage: 44000),
        log: log,
      ).single;
      expect(f.code, FindingCode.logMileageAfterNext);
      expect(f.otherMiles, 43000);
    });

    test('equal mileage is fine (two jobs on one visit, a day apart)', () {
      expect(
        check(entry('a', date: DateTime(2026, 8, 1), mileage: 38000), log: log),
        isEmpty,
      );
    });

    test('entries on the same day are not ordered', () {
      final sameDay = [
        entry('x', items: const ['tires'], mileage: 50000),
      ];
      expect(check(entry('a', mileage: 41000), log: sameDay), isEmpty);
    });

    test('only the nearest neighbour counts', () {
      final many = [
        entry('1', date: DateTime(2026, 1, 1), mileage: 99999),
        entry('2', date: DateTime(2026, 6, 1), mileage: 38000),
      ];
      // The January entry is further back; the June one is the previous.
      expect(
        check(
          entry('a', date: DateTime(2026, 8, 1), mileage: 40000),
          log: many,
        ),
        isEmpty,
      );
    });
  });

  group('cost', () {
    test('\$10,000 is allowed, one cent more warns', () {
      expect(check(entry('a', cost: 1000000)), isEmpty);
      final f = check(entry('a', cost: 1000001)).single;
      expect((f.code, f.miles), (FindingCode.logCostVeryHigh, 1000001));
    });
  });

  group('verifyServiceLog', () {
    final vehicle = Vehicle(
      id: 'v',
      vin: 'x',
      year: 2020,
      make: 'm',
      model: 'm',
      powertrain: Powertrain.gas,
      odometerMiles: 41000,
      lastSync: DateTime(2026, 10, 1),
      odometerHistory: [OdometerReading(DateTime(2026, 10, 1), 41000)],
    );
    final log = [entry('prev', date: DateTime(2026, 9, 1), mileage: 40500)];

    List<Finding> verify(ServiceLogEntry e) => verifyServiceLog(
      entry: e,
      vehicle: vehicle,
      log: log,
      itemNames: names,
      now: now,
    );

    test('a normal entry passes both checks', () {
      expect(verify(entry('a', mileage: 41300)), isEmpty);
    });

    test(
      'an extra zero is caught by the odometer check before it moves the odometer',
      () {
        final f = verify(entry('a', mileage: 413000));
        expect(codes(f), [FindingCode.odometerPaceTooHigh]);
      },
    );

    test('a mileage lower than the odometer is reported once, not twice', () {
      final f = verify(entry('a', mileage: 40000));
      expect(codes(f), [FindingCode.odometerLowerThanBefore]);
    });

    test('unrelated findings from both checks are kept', () {
      final f = verify(
        entry('a', mileage: 41300, items: const [], cost: 2000000),
      );
      expect(codes(f).toSet(), {
        FindingCode.logNoItems,
        FindingCode.logCostVeryHigh,
      });
    });
  });
}
