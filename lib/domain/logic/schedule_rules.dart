import '../models/enums.dart';
import '../models/service_item.dart';
import '../models/vehicle.dart';

const _year = Duration(days: 365);

const _gasOil = ServiceItemTemplate(
  key: 'engine-oil',
  name: 'Engine oil & filter',
  category: ServiceCategory.oil,
  distanceIntervalMiles: 5000,
  timeInterval: Duration(days: 180),
);

const _common = [
  ServiceItemTemplate(
    key: 'cabin-filter',
    name: 'Cabin air filter',
    category: ServiceCategory.filter,
    distanceIntervalMiles: 15000,
    timeInterval: _year,
  ),
  ServiceItemTemplate(
    key: 'brake-fluid',
    name: 'Brake fluid',
    category: ServiceCategory.fluid,
    distanceIntervalMiles: 30000,
    timeInterval: Duration(days: 730),
  ),
  ServiceItemTemplate(
    key: 'tire-rotation',
    name: 'Tire rotation',
    category: ServiceCategory.tires,
    distanceIntervalMiles: 6000,
    timeInterval: Duration(days: 180),
  ),
];

const _gasOnly = [
  _gasOil,
  ServiceItemTemplate(
    key: 'engine-air-filter',
    name: 'Engine air filter',
    category: ServiceCategory.filter,
    distanceIntervalMiles: 20000,
    timeInterval: Duration(days: 730),
  ),
  ServiceItemTemplate(
    key: 'coolant',
    name: 'Coolant',
    category: ServiceCategory.fluid,
    distanceIntervalMiles: 60000,
    timeInterval: Duration(days: 1825),
  ),
];

const _evOnly = [
  ServiceItemTemplate(
    key: 'ev-coolant',
    name: 'Battery & drive-unit coolant',
    category: ServiceCategory.fluid,
    distanceIntervalMiles: 100000,
    timeInterval: Duration(days: 1825),
  ),
  ServiceItemTemplate(
    key: '12v-battery',
    name: '12V battery',
    category: ServiceCategory.battery,
    timeInterval: Duration(days: 1460),
  ),
];

/// Default schedule for [powertrain]. EVs get no oil items and the EV set
/// (cabin filter, coolant, brake fluid, tires, 12V battery). Intervals are
/// generic starting points, not manufacturer data.
List<ServiceItemTemplate> defaultScheduleFor(Powertrain powertrain) =>
    switch (powertrain) {
      Powertrain.ev => [..._common, ..._evOnly],
      Powertrain.gas || Powertrain.hybrid => [..._common, ..._gasOnly],
    };

/// Whether [template] makes sense on [powertrain] (no oil items on an EV).
bool templateAppliesTo(ServiceItemTemplate template, Powertrain powertrain) =>
    !(powertrain == Powertrain.ev && template.category == ServiceCategory.oil);

/// Items a vehicle's mods add to its schedule. Each starts from the mod's
/// install mileage/date. Ids are `<modId>:<templateKey>`.
List<ServiceItem> itemsFromMods(Vehicle vehicle) => [
      for (final mod in vehicle.mods)
        for (final t in mod.scheduleAdditions)
          if (templateAppliesTo(t, vehicle.powertrain))
            t.instantiate(
              id: '${mod.id}:${t.key}',
              vehicleId: vehicle.id,
              currentMileage: mod.installedAtMileage ?? vehicle.odometerMiles,
              today: mod.installedOn,
              sourceModId: mod.id,
            ),
    ];

/// Base schedule from the powertrain rule set plus mod-added items.
List<ServiceItem> buildSchedule(Vehicle vehicle, {required DateTime today}) => [
      for (final t in defaultScheduleFor(vehicle.powertrain))
        t.instantiate(
          id: '${vehicle.id}:${t.key}',
          vehicleId: vehicle.id,
          currentMileage: vehicle.odometerMiles,
          today: today,
        ),
      ...itemsFromMods(vehicle),
    ];
