import 'package:drift/drift.dart';

import '../../domain/domain.dart';
import '../../domain/repositories.dart';
import '../db/app_database.dart';

Future<List<Part>> loadShelf(AppDatabase db) async {
  final rows = await (db.select(
    db.parts,
  )..orderBy([(t) => OrderingTerm.asc(CustomExpression<int>('rowid'))])).get();
  final links = await db.select(db.partVehicles).get();
  return [
    for (final r in rows)
      Part(
        id: r.id,
        name: r.name,
        partNumber: r.partNumber,
        quantity: r.quantity,
        unit: r.unit,
        compatibleVehicleIds: [
          for (final l in links.where((l) => l.partId == r.id)) l.vehicleId,
        ],
      ),
  ];
}

class DriftPartsRepository implements PartsRepository {
  DriftPartsRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Part>> watchAll() =>
      _db.watchTables({_db.parts, _db.partVehicles}, () => loadShelf(_db));

  @override
  Future<void> upsert(Part p) => _db.transaction(() async {
    await _db
        .into(_db.parts)
        .insertOnConflictUpdate(
          PartsCompanion.insert(
            id: p.id,
            name: p.name,
            partNumber: Value(p.partNumber),
            quantity: p.quantity,
            unit: Value(p.unit),
          ),
        );
    await (_db.delete(
      _db.partVehicles,
    )..where((l) => l.partId.equals(p.id))).go();
    for (final v in p.compatibleVehicleIds) {
      await _db
          .into(_db.partVehicles)
          .insert(PartVehiclesCompanion.insert(partId: p.id, vehicleId: v));
    }
  });

  @override
  Future<void> delete(String partId) =>
      (_db.delete(_db.parts)..where((p) => p.id.equals(partId))).go();
}
