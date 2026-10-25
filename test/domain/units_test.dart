import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/units.dart';

void main() {
  const imperial = Units(UnitSystem.imperial);
  const metric = Units(UnitSystem.metric);

  test('imperial passes through', () {
    expect(imperial.distance(41200), 41200);
    expect(imperial.formatDistance(41200), '41,200 mi');
    expect(imperial.formatTemperature(212), '212°F');
  });

  test('metric converts distance, temperature and pressure', () {
    expect(metric.distance(100), 161);
    expect(metric.formatDistance(41200), '66,305 km');
    expect(metric.formatTemperature(212), '100°C');
    expect(metric.formatTemperature(32), '0°C');
    expect(metric.pressure(33), 228);
  });

  test('display input converts back to stored miles', () {
    expect(metric.milesFromDisplay(160.9), 100);
    expect(imperial.milesFromDisplay(500), 500);
  });

  test('round trip stays within a mile', () {
    for (final miles in [0, 1, 999, 41200, 250000]) {
      expect((metric.milesFromDisplay(metric.distance(miles)) - miles).abs(), lessThanOrEqualTo(1));
    }
  });

  test('grouping handles small and negative values', () {
    expect(imperial.formatDistance(0), '0 mi');
    expect(imperial.formatDistance(999), '999 mi');
    expect(imperial.formatDistance(-1500), '-1,500 mi');
  });
}
