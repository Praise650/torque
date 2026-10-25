import 'package:drift/drift.dart';

import '../../domain/domain.dart';
import '../../domain/repositories.dart';
import '../db/app_database.dart';

class DriftVehicleRepository implements VehicleRepository {
  DriftVehicleRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Vehicle>> watchAll() => _db.watchTables({
    _db.vehicles,
    _db.mods,
    _db.modTemplates,
    _db.odometerReadings,
  }, _loadAll);

  Future<List<Vehicle>> _loadAll() async {
    final rows =
        await (_db.select(_db.vehicles)..orderBy([
              (t) => OrderingTerm.asc(CustomExpression<int>('rowid')),
            ]))
            .get();
    final mods = await _db.select(_db.mods).get();
    final templates = await _db.select(_db.modTemplates).get();
    final readings = await (_db.select(
      _db.odometerReadings,
    )..orderBy([(t) => OrderingTerm.asc(t.date)])).get();

    return [
      for (final v in rows)
        Vehicle(
          id: v.id,
          vin: v.vin,
          year: v.year,
          make: v.make,
          model: v.model,
          trim: v.trim,
          powertrain: v.powertrain,
          specs: VehicleSpecs(
            engine: v.engine,
            output: v.output,
            transmission: v.transmission,
            oilSpec: v.oilSpec,
            coolant: v.coolant,
            tires: v.tires,
            pressureFront: v.pressureFront,
            pressureRear: v.pressureRear,
          ),
          odometerMiles: v.odometerMiles,
          odometerSource: v.odometerSource,
          lastSync: v.lastSync,
          plate: v.plate,
          mods: [
            for (final m in mods.where((m) => m.vehicleId == v.id))
              Mod(
                id: m.id,
                name: m.name,
                installedOn: m.installedOn,
                installedAtMileage: m.installedAtMileage,
                scheduleAdditions: [
                  for (final t in templates.where((t) => t.modId == m.id))
                    ServiceItemTemplate(
                      key: t.key,
                      name: t.name,
                      spec: t.spec,
                      category: t.category,
                      distanceIntervalMiles: t.distanceIntervalMiles,
                      timeInterval: t.timeIntervalDays == null
                          ? null
                          : Duration(days: t.timeIntervalDays!),
                    ),
                ],
              ),
          ],
          odometerHistory: [
            for (final r in readings.where((r) => r.vehicleId == v.id))
              OdometerReading(r.date, r.miles),
          ],
        ),
    ];
  }

  @override
  Future<void> upsert(Vehicle v) => _db.transaction(() async {
    await _db
        .into(_db.vehicles)
        .insertOnConflictUpdate(
          VehiclesCompanion.insert(
            id: v.id,
            vin: v.vin,
            year: v.year,
            make: v.make,
            model: v.model,
            trim: Value(v.trim),
            powertrain: v.powertrain,
            engine: Value(v.specs.engine),
            output: Value(v.specs.output),
            transmission: Value(v.specs.transmission),
            oilSpec: Value(v.specs.oilSpec),
            coolant: Value(v.specs.coolant),
            tires: Value(v.specs.tires),
            pressureFront: Value(v.specs.pressureFront),
            pressureRear: Value(v.specs.pressureRear),
            odometerMiles: v.odometerMiles,
            odometerSource: v.odometerSource,
            lastSync: Value(v.lastSync),
            plate: Value(v.plate),
          ),
        );

    // Child collections are replaced wholesale.
    await (_db.delete(_db.mods)..where((m) => m.vehicleId.equals(v.id))).go();
    for (final m in v.mods) {
      await _db
          .into(_db.mods)
          .insert(
            ModsCompanion.insert(
              id: m.id,
              vehicleId: v.id,
              name: m.name,
              installedOn: m.installedOn,
              installedAtMileage: Value(m.installedAtMileage),
            ),
          );
      for (final t in m.scheduleAdditions) {
        await _db
            .into(_db.modTemplates)
            .insert(
              ModTemplatesCompanion.insert(
                modId: m.id,
                key: t.key,
                name: t.name,
                spec: Value(t.spec),
                category: t.category,
                distanceIntervalMiles: Value(t.distanceIntervalMiles),
                timeIntervalDays: Value(t.timeInterval?.inDays),
              ),
            );
      }
    }

    await (_db.delete(
      _db.odometerReadings,
    )..where((r) => r.vehicleId.equals(v.id))).go();
    for (final r in v.odometerHistory) {
      await _db
          .into(_db.odometerReadings)
          .insert(
            OdometerReadingsCompanion.insert(
              vehicleId: v.id,
              date: r.date,
              miles: r.miles,
            ),
          );
    }
  });

  @override
  Future<void> delete(String vehicleId) =>
      (_db.delete(_db.vehicles)..where((v) => v.id.equals(vehicleId))).go();

  @override
  Future<void> recordOdometer(
    String vehicleId, {
    required int miles,
    required OdometerSource source,
    required DateTime at,
  }) => _db.transaction(() async {
    await (_db.update(
      _db.vehicles,
    )..where((v) => v.id.equals(vehicleId))).write(
      VehiclesCompanion(
        odometerMiles: Value(miles),
        odometerSource: Value(source),
        lastSync: Value(at),
      ),
    );
    await _db
        .into(_db.odometerReadings)
        .insert(
          OdometerReadingsCompanion.insert(
            vehicleId: vehicleId,
            date: at,
            miles: miles,
          ),
        );
  });
}
