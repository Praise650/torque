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
          .map((rows) => rows.map(recallFromRow).toList());

  @override
  Future<void> replaceForVehicle(String vehicleId, List<Recall> recalls) =>
      _db.transaction(() async {
        await (_db.delete(
          _db.recalls,
        )..where((r) => r.vehicleId.equals(vehicleId))).go();
        for (final r in recalls) {
          await _db
              .into(_db.recalls)
              .insert(
                RecallsCompanion.insert(
                  campaignId: r.campaignId,
                  vehicleId: vehicleId,
                  summary: r.summary,
                  status: r.status,
                  reportedOn: Value(r.reportedOn),
                ),
              );
        }
      });
}
