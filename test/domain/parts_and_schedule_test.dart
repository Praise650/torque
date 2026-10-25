import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';

void main() {
  final data = SampleData();
  final today = data.today;

  group('parts', () {
    test('availability flags the missing filter', () {
      final oil = data.mx5Schedule.firstWhere((i) => i.category == ServiceCategory.oil);
      final a = partsAvailability(oil, data.parts);
      expect(a.onHand, isFalse);
      expect(a.short.map((r) => r.partId), ['p-oil-filter']);
    });

    test('item with no parts is not "on hand"', () {
      final i = data.mx5Schedule.firstWhere((i) => i.category == ServiceCategory.tires);
      expect(partsAvailability(i, data.parts).onHand, isFalse);
    });

    test('restock lists parts short for due items only', () {
      final items = data.mx5Schedule;
      final statuses = {
        for (final i in items)
          i: computeStatus(i, currentMiles: data.mx5.odometerMiles, today: today).status,
      };
      final need = partsNeedingRestock(itemStatuses: statuses, shelf: data.parts);
      expect(need.map((p) => p.id), ['p-oil-filter']);
    });

    test('consume decrements, clamps at 0, reports depletion', () {
      final oil = data.mx5Schedule.firstWhere((i) => i.category == ServiceCategory.oil);
      final r = consumeParts(data.parts, [oil]);
      expect(r.shelf.firstWhere((p) => p.id == 'p-oil').quantity, 0);
      expect(r.shelf.firstWhere((p) => p.id == 'p-oil-filter').quantity, 0);
      // Only the jug newly hit zero; the filter was already at 0.
      expect(r.depleted.map((p) => p.id), ['p-oil']);
    });

    test('reservedQuantity sums across items', () {
      final oil = data.mx5Schedule.firstWhere((i) => i.category == ServiceCategory.oil);
      expect(reservedQuantity(data.parts.first, [oil, oil]), 2);
    });
  });

  group('logging', () {
    test('resets last done and consumes parts', () {
      final items = data.mx5Schedule;
      final oil = items.firstWhere((i) => i.category == ServiceCategory.oil);
      final entry = ServiceLogEntry(
        id: 'l1',
        vehicleId: 'v-mx5',
        date: today,
        mileage: 41200,
        serviceItemIds: [oil.id],
      );
      final r = applyServiceLog(entry, items: items, shelf: data.parts);
      final updated = r.items.firstWhere((i) => i.id == oil.id);
      expect(updated.lastDoneMileage, 41200);
      expect(updated.lastDoneDate, today);
      expect(computeStatus(updated, currentMiles: 41200, today: today).status, ServiceStatus.ok);
      expect(r.depleted.map((p) => p.id), ['p-oil']);
      // Untouched items stay as they were.
      expect(r.items.length, items.length);
    });
  });

  group('schedule rules', () {
    test('EV schedule has no oil items', () {
      final items = buildSchedule(data.ioniq5, today: today);
      expect(items.where((i) => i.category == ServiceCategory.oil), isEmpty);
    });

    test('EV schedule has the EV set', () {
      final cats = buildSchedule(data.ioniq5, today: today).map((i) => i.category).toSet();
      expect(cats, containsAll([
        ServiceCategory.filter,
        ServiceCategory.fluid,
        ServiceCategory.tires,
        ServiceCategory.battery,
      ]));
    });

    test('gas schedule has oil', () {
      final items = buildSchedule(data.mx5, today: today);
      expect(items.any((i) => i.category == ServiceCategory.oil), isTrue);
    });

    test('mod adds schedule items with source and install baseline', () {
      final pad = buildSchedule(data.mx5, today: today).firstWhere((i) => i.sourceModId == 'mod-pads');
      expect(pad.name, 'Brake pad check');
      expect(pad.lastDoneMileage, 39800);
    });

    test('oil template from a mod is dropped on an EV', () {
      final ev = Vehicle(
        id: 'e',
        vin: 'X',
        year: 2024,
        make: 'M',
        model: 'E',
        powertrain: Powertrain.ev,
        odometerMiles: 100,
        mods: [
          Mod(
            id: 'm',
            name: 'x',
            installedOn: today,
            scheduleAdditions: const [
              ServiceItemTemplate(
                key: 'oil',
                name: 'Oil',
                category: ServiceCategory.oil,
                distanceIntervalMiles: 1000,
              ),
            ],
          ),
        ],
      );
      expect(itemsFromMods(ev), isEmpty);
    });
  });

  test('user initials', () {
    expect(data.user.initials, 'EO');
  });
}
