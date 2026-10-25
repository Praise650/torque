import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';

void main() {
  final today = DateTime(2026, 6, 1);
  ServiceItem item({int? miles, int? days}) => ServiceItem(
        id: 'i',
        vehicleId: 'v',
        name: 'x',
        distanceIntervalMiles: miles,
        timeInterval: days == null ? null : Duration(days: days),
        lastDoneMileage: 10000,
        lastDoneDate: DateTime(2026, 5, 1),
      );

  test('distance estimate uses average miles/month', () {
    // 1000 mi left at 1000 mi/month ≈ 30.4 days → 31 days (ceil).
    final e = estimateDueDate(item(miles: 5000), currentMiles: 14000, today: today, milesPerMonth: 1000);
    expect(e!.basis, DueBasis.distance);
    expect(e.date, DateTime(2026, 7, 2));
  });

  test('time due date wins when earlier', () {
    final e = estimateDueDate(item(miles: 5000, days: 40), currentMiles: 10000, today: today, milesPerMonth: 500);
    expect(e!.basis, DueBasis.time);
    expect(e.date, DateTime(2026, 6, 10));
  });

  test('distance wins when earlier', () {
    final e = estimateDueDate(item(miles: 5000, days: 365), currentMiles: 14900, today: today, milesPerMonth: 1000);
    expect(e!.basis, DueBasis.distance);
  });

  test('no mileage average falls back to time', () {
    final e = estimateDueDate(item(miles: 5000, days: 40), currentMiles: 10000, today: today);
    expect(e!.basis, DueBasis.time);
  });

  test('distance-only without average is null', () {
    expect(estimateDueDate(item(miles: 5000), currentMiles: 10000, today: today), isNull);
  });

  test('already past distance clamps to today', () {
    final e = estimateDueDate(item(miles: 5000), currentMiles: 16000, today: today, milesPerMonth: 1000);
    expect(e!.date, today);
  });

  group('averageMilesPerMonth', () {
    test('computes from first and last reading', () {
      final avg = averageMilesPerMonth([
        OdometerReading(DateTime(2026, 1, 1), 1000),
        OdometerReading(DateTime(2026, 7, 1), 4000),
      ]);
      expect(avg, closeTo(3000 / (181 / 30.4375), 1e-6));
    });
    test('order independent', () {
      final a = OdometerReading(DateTime(2026, 1, 1), 1000);
      final b = OdometerReading(DateTime(2026, 4, 1), 2500);
      expect(averageMilesPerMonth([b, a]), averageMilesPerMonth([a, b]));
    });
    test('null for <2 readings or <7 day span', () {
      expect(averageMilesPerMonth([]), isNull);
      expect(
        averageMilesPerMonth([
          OdometerReading(DateTime(2026, 1, 1), 1000),
          OdometerReading(DateTime(2026, 1, 3), 1100),
        ]),
        isNull,
      );
    });
  });
}
