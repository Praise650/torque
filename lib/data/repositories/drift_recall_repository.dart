import 'package:drift/drift.dart';

import '../../domain/domain.dart';
import '../../domain/repositories.dart';
import '../db/app_database.dart';
import 'mappers.dart';

class DriftRecallRepository implements RecallRepository {
  DriftRecallRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Recall>> watch(String vehicleId) =>
      (_db.select(_db.recalls)..where((r) => r.vehicleId.equals(vehicleId)))
          .watch()
          .map((rows) => rows.map(recallFromRow).toList()..sort(Recall.compare));

  @override
  Future<void> replaceForVehicle(String vehicleId, List<Recall> recalls) =>
      _db.transaction(() async {
        await (_db.delete(
          _db.recalls,
        )..where((r) => r.vehicleId.equals(vehicleId))).go();
        for (final r in recalls) {
          await _db.into(_db.recalls).insert(_row(vehicleId, r, r.status));
        }
      });

  @override
  Future<List<Recall>> saveLookup(
    String vehicleId,
    List<Recall> found, {
    required DateTime at,
  }) => _db.transaction(() async {
    // The vehicle may have been deleted while the lookup was running.
    final vehicle = await (_db.select(
      _db.vehicles,
    )..where((v) => v.id.equals(vehicleId))).getSingleOrNull();
    if (vehicle == null) return const <Recall>[];

    final stored = {
      for (final r in await (_db.select(
        _db.recalls,
      )..where((r) => r.vehicleId.equals(vehicleId))).get())
        r.campaignId: r.status,
    };
    for (final r in found) {
      await _db
          .into(_db.recalls)
          .insertOnConflictUpdate(
            _row(vehicleId, r, stored[r.campaignId] ?? r.status),
          );
    }
    await _db
        .into(_db.recallChecks)
        .insertOnConflictUpdate(
          RecallChecksCompanion.insert(vehicleId: vehicleId, checkedAt: at),
        );
    return [
      for (final r in found)
        if (!stored.containsKey(r.campaignId)) r,
    ];
  });

  @override
  Stream<Map<String, DateTime>> watchCheckedAt() => _db
      .select(_db.recallChecks)
      .watch()
      .map((rows) => {for (final r in rows) r.vehicleId: r.checkedAt});

  @override
  Future<void> setStatus(
    String vehicleId,
    String campaignId,
    RecallStatus status,
  ) =>
      (_db.update(_db.recalls)..where(
            (r) =>
                r.vehicleId.equals(vehicleId) &
                r.campaignId.equals(campaignId),
          ))
          .write(RecallsCompanion(status: Value(status)));

  RecallsCompanion _row(String vehicleId, Recall r, RecallStatus status) =>
      RecallsCompanion.insert(
        campaignId: r.campaignId,
        vehicleId: vehicleId,
        summary: r.summary,
        status: status,
        reportedOn: Value(r.reportedOn),
        component: Value(r.component),
        consequence: Value(r.consequence),
        remedy: Value(r.remedy),
        parkIt: Value(r.parkIt),
        parkOutside: Value(r.parkOutside),
      );
}
