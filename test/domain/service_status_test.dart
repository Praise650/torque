import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';

ServiceItem item({int? miles, int? days, int lastMiles = 10000, DateTime? last}) =>
    ServiceItem(
      id: 'i',
      vehicleId: 'v',
      name: 'x',
      distanceIntervalMiles: miles,
      timeInterval: days == null ? null : Duration(days: days),
      lastDoneMileage: lastMiles,
      lastDoneDate: last ?? DateTime(2026, 1, 1),
    );

final today = DateTime(2026, 1, 11); // 10 days after last done

ItemStatus statusOf(ServiceItem i, int current) =>
    computeStatus(i, currentMiles: current, today: today);

void main() {
  group('distance only', () {
    test('ok when far from due', () {
      final s = statusOf(item(miles: 5000), 11000);
      expect(s.status, ServiceStatus.ok);
      expect(s.remainingMiles, 4000);
      expect(s.remainingDays, isNull);
      expect(s.distanceProgress, closeTo(0.2, 1e-9));
    });
    test('soon at the lead boundary (1000 remaining)', () {
      expect(statusOf(item(miles: 5000), 14000).status, ServiceStatus.soon);
    });
    test('ok one mile outside the lead window', () {
      expect(statusOf(item(miles: 5000), 13999).status, ServiceStatus.ok);
    });
    test('exactly zero remaining is soon, not overdue', () {
      final s = statusOf(item(miles: 5000), 15000);
      expect(s.status, ServiceStatus.soon);
      expect(s.remainingMiles, 0);
    });
    test('overdue one mile past', () {
      final s = statusOf(item(miles: 5000), 15001);
      expect(s.status, ServiceStatus.overdue);
      expect(s.remainingMiles, -1);
    });
    test('progress exceeds 1.0 when overdue', () {
      expect(statusOf(item(miles: 5000), 15300).progress, closeTo(1.06, 1e-9));
    });
  });

  group('time only', () {
    test('ok', () => expect(statusOf(item(days: 100), 10000).status, ServiceStatus.ok));
    test('soon at 30 days remaining', () {
      final s = statusOf(item(days: 40), 10000); // 10 used, 30 left
      expect(s.remainingDays, 30);
      expect(s.status, ServiceStatus.soon);
    });
    test('ok at 31 days remaining', () {
      expect(statusOf(item(days: 41), 10000).status, ServiceStatus.ok);
    });
    test('zero days remaining is soon', () {
      expect(statusOf(item(days: 10), 10000).status, ServiceStatus.soon);
    });
    test('overdue one day past', () {
      final s = statusOf(item(days: 9), 10000);
      expect(s.status, ServiceStatus.overdue);
      expect(s.remainingDays, -1);
    });
    test('ignores time of day', () {
      final i = item(days: 10, last: DateTime(2026, 1, 1, 23, 59));
      final s = computeStatus(i, currentMiles: 0, today: DateTime(2026, 1, 11, 0, 1));
      expect(s.remainingDays, 0);
    });
  });

  group('both intervals — worse wins', () {
    test('distance overdue, time ok', () {
      expect(statusOf(item(miles: 5000, days: 365), 16000).status, ServiceStatus.overdue);
    });
    test('time overdue, distance ok', () {
      expect(statusOf(item(miles: 5000, days: 5), 10100).status, ServiceStatus.overdue);
    });
    test('distance soon, time ok', () {
      expect(statusOf(item(miles: 5000, days: 365), 14500).status, ServiceStatus.soon);
    });
    test('time soon, distance ok', () {
      expect(statusOf(item(miles: 5000, days: 20), 10100).status, ServiceStatus.soon);
    });
    test('overdue beats soon', () {
      expect(statusOf(item(miles: 5000, days: 15), 15001).status, ServiceStatus.overdue);
    });
    test('progress is the larger of the two', () {
      final s = statusOf(item(miles: 5000, days: 20), 10500); // 0.1 vs 0.5
      expect(s.progress, closeTo(0.5, 1e-9));
    });
  });

  test('custom lead time is honoured', () {
    final s = computeStatus(
      item(miles: 5000),
      currentMiles: 13000,
      today: today,
      reminders: const ReminderSettings(leadDistanceMiles: 2000),
    );
    expect(s.status, ServiceStatus.soon);
  });

  test('item with no interval is rejected', () {
    expect(() => item(), throwsAssertionError);
  });
}
