import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/history_export.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/domain/units.dart';

void main() {
  final data = SampleData();
  final car = data.vehicles.first;
  final item = data.mx5Schedule.first;

  ServiceLogEntry entry(String id, DateTime date, {String? shop, String? notes, int? cost, String? itemId}) =>
      ServiceLogEntry(
        id: id,
        vehicleId: car.id,
        date: date,
        mileage: 1000,
        serviceItemIds: [itemId ?? item.id],
        shop: shop,
        notes: notes,
        costCents: cost,
      );

  List<String> csv(ServiceLogEntry e, [UnitSystem system = UnitSystem.imperial]) => historyCsv([
        buildHistory(car, [e], data.mx5Schedule),
      ], Units(system)).split('\r\n');

  test('orders visits by date and names items, including removed ones', () {
    final h = buildHistory(car, [
      entry('b', DateTime(2026, 5, 1), itemId: 'gone'),
      entry('a', DateTime(2025, 5, 1)),
    ], data.mx5Schedule);
    expect(h.visits.map((v) => v.entry.id), ['a', 'b']);
    expect(h.visits.map((v) => v.services.single), [item.name, removedItemName]);
  });

  test('writes a header and one row per visit in the chosen units', () {
    final lines = csv(entry('a', DateTime(2026, 3, 9), cost: 8950), UnitSystem.metric);
    expect(lines.first, startsWith('\uFEFFVehicle,VIN,Date,Odometer (km)'));
    expect(lines[1], '${car.displayName},${car.vin},2026-03-09,1609,${item.name},DIY,89.50,');
  });

  test('quotes separators and defuses formulas', () {
    final row = csv(entry('a', DateTime(2026), shop: '=HYPERLINK("x")', notes: 'one, "two"\nthree'))
        .sublist(1)
        .join('\r\n');
    expect(row, contains('"\'=HYPERLINK(""x"")"'));
    expect(row, contains('"one, ""two""\nthree"'));
  });
}
