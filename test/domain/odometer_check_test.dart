import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';

void main() {
  final now = DateTime(2026, 10, 8, 12);

  List<FindingCode> codes(List<Finding> f) => [for (final x in f) x.code];

  List<Finding> check(
    int miles, {
    DateTime? at,
    List<OdometerReading> history = const [],
    int? year,
  }) => checkOdometer(
    miles: miles,
    at: at ?? now,
    now: now,
    history: history,
    vehicleYear: year,
  );

  final history = [
    OdometerReading(DateTime(2026, 8, 1), 40000),
    OdometerReading(DateTime(2026, 9, 1), 41000),
  ];

  group('bounds', () {
    test('a normal first reading passes', () => expect(check(41200), isEmpty));
    test('zero is allowed (a new car)', () => expect(check(0), isEmpty));

    test('negative and absurd readings are blocked', () {
      expect(
        check(-1).single,
        const Finding(FindingCode.odometerNegative, Severity.block),
      );
      final f = check(1500001).single;
      expect(
        (f.code, f.severity),
        (FindingCode.odometerTooHigh, Severity.block),
      );
      expect(check(1500000), isEmpty); // the limit itself is allowed
    });

    test('a date after today is blocked, today and yesterday are not', () {
      expect(
        check(41200, at: DateTime(2026, 10, 9)).single.code,
        FindingCode.odometerInFuture,
      );
      expect(
        check(41200, at: DateTime(2026, 10, 8, 23, 59)),
        isEmpty,
      ); // later today
      expect(check(41200, at: DateTime(2026, 10, 7)), isEmpty);
    });
  });

  group('against earlier readings', () {
    test(
      'higher is fine',
      () => expect(check(41800, history: history), isEmpty),
    );
    test(
      'the same reading is fine (nothing driven)',
      () => expect(check(41000, history: history), isEmpty),
    );

    test('lower than the last reading warns, with the numbers', () {
      final f = check(39600, history: history).single;
      expect(f.code, FindingCode.odometerLowerThanBefore);
      expect(f.severity, Severity.warn);
      expect(
        (f.miles, f.otherMiles, f.date),
        (39600, 41000, DateTime(2026, 9, 1)),
      );
    });

    test('a six-digit odometer wrapping past 999,999 is not a mistake', () {
      final high = [OdometerReading(DateTime(2026, 9, 1), 999000)];
      expect(check(500, history: high), isEmpty);
      expect(
        check(150000, history: high).single.code,
        FindingCode.odometerLowerThanBefore,
      );
    });

    test('the pace limit is 1,000 a day, inclusive', () {
      // 30 days after Sep 1 reading is Oct 1. Use explicit dates.
      final h = [OdometerReading(DateTime(2026, 10, 1), 40000)];
      // Oct 8 is 7 days later: 7,000 is exactly the limit, 7,001 is over it.
      expect(check(47000, history: h), isEmpty);
      final f = check(47001, history: h).single;
      expect((f.code, f.days), (FindingCode.odometerPaceTooHigh, 7));
    });

    test('a reading on the same day counts as one day, not zero', () {
      final h = [OdometerReading(DateTime(2026, 10, 8, 8), 40000)];
      expect(check(41000, history: h), isEmpty);
      expect(
        check(41001, history: h).single.code,
        FindingCode.odometerPaceTooHigh,
      );
    });

    test('a long gap allows a lot of miles', () {
      final h = [OdometerReading(DateTime(2024, 10, 8), 10000)];
      expect(check(40000, history: h), isEmpty); // 30,000 mi over two years
    });
  });

  group('against later readings', () {
    test('a past reading higher than a later one warns', () {
      final f = check(41500, at: DateTime(2026, 8, 15), history: history);
      // After Aug 1 (40,000) and before Sep 1 (41,000): 41,500 is above Sep's.
      expect(codes(f), contains(FindingCode.odometerHigherThanLater));
      expect(
        f
            .firstWhere((x) => x.code == FindingCode.odometerHigherThanLater)
            .otherMiles,
        41000,
      );
    });

    test('a past reading between its neighbours is fine', () {
      expect(
        check(40500, at: DateTime(2026, 8, 15), history: history),
        isEmpty,
      );
    });
  });

  group('for the car\'s age', () {
    test('100,000 miles a year is the limit, inclusive', () {
      // A 2025 model in 2026 is in its second model year: 200,000 allowed.
      expect(check(200000, year: 2025), isEmpty);
      expect(
        check(200001, year: 2025).single.code,
        FindingCode.odometerHighForAge,
      );
    });

    test('a car from next model year counts as one year, not zero', () {
      expect(check(100000, year: 2027), isEmpty);
      expect(
        check(100001, year: 2027).single.code,
        FindingCode.odometerHighForAge,
      );
    });

    test(
      'skipped when the year is unknown',
      () => expect(check(900000), isEmpty),
    );
  });

  test('several things can be wrong at once', () {
    final f = check(1600000, history: history);
    expect(codes(f), [
      FindingCode.odometerTooHigh,
    ]); // blocking ones stand alone
    expect(f.blocked, isTrue);
  });

  group('odometerReadingsOf', () {
    Vehicle car({
      int miles = 41200,
      List<OdometerReading> h = const [],
      DateTime? sync,
    }) => Vehicle(
      id: 'v',
      vin: 'x',
      year: 2020,
      make: 'm',
      model: 'm',
      powertrain: Powertrain.gas,
      odometerMiles: miles,
      odometerHistory: h,
      lastSync: sync,
    );

    test('adds the current odometer when the history stops short of it', () {
      final r = odometerReadingsOf(
        car(h: history, sync: DateTime(2026, 10, 1)),
      );
      expect(r.last.miles, 41200);
      expect(r.length, 3);
    });

    test('does not repeat a reading the history already ends on', () {
      final r = odometerReadingsOf(car(miles: 41000, h: history));
      expect(r.length, 2);
    });

    test(
      'an empty history with no sync date gives nothing to compare with',
      () {
        expect(odometerReadingsOf(car()), isEmpty);
      },
    );
  });
}
