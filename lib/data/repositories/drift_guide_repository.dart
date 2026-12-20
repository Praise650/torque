import 'package:drift/drift.dart';

import '../../domain/domain.dart';
import '../../domain/repositories.dart';
import '../db/app_database.dart';
import 'mappers.dart';

class DriftGuideRepository implements GuideRepository {
  DriftGuideRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Guide>> watchAll() => _db
      .select(_db.guides)
      .watch()
      .map((rows) => rows.map(guideFromRow).toList());

  @override
  Future<Guide?> get(String id) async {
    final row = await (_db.select(
      _db.guides,
    )..where((g) => g.id.equals(id))).getSingleOrNull();
    return row == null ? null : guideFromRow(row);
  }

  @override
  Future<void> upsert(Guide g) => _db
      .into(_db.guides)
      .insertOnConflictUpdate(
        GuidesCompanion.insert(
          id: g.id,
          title: g.title,
          kicker: Value(g.kicker),
          difficulty: g.difficulty,
          durationMinutes: g.duration.inMinutes,
          body: guideBodyToJson(g),
        ),
      );

  @override
  Stream<Set<String>> watchSavedIds() => _db
      .select(_db.savedGuides)
      .watch()
      .map((rows) => {for (final r in rows) r.guideId});

  @override
  Future<void> setSaved(String guideId, bool saved) => saved
      ? _db
            .into(_db.savedGuides)
            .insertOnConflictUpdate(
              SavedGuidesCompanion.insert(
                guideId: guideId,
                savedAt: DateTime.now(),
              ),
            )
      : (_db.delete(
          _db.savedGuides,
        )..where((g) => g.guideId.equals(guideId))).go();
}
