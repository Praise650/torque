import 'package:drift/drift.dart';

import '../../domain/repositories.dart';
import '../db/app_database.dart';

class DriftReminderLogRepository implements ReminderLogRepository {
  DriftReminderLogRepository(this._db);

  final AppDatabase _db;

  @override
  Future<Set<String>> sentKeys(DateTime now) async {
    final rows = await (_db.select(_db.reminderLog)..where((r) => r.fireAt.isSmallerOrEqualValue(now))).get();
    return {for (final r in rows) r.key};
  }

  @override
  Future<void> replacePending(Map<String, DateTime> pending, {required DateTime now}) =>
      _db.transaction(() async {
        await (_db.delete(_db.reminderLog)
              ..where((r) => r.fireAt.isBiggerThanValue(now) | r.fireAt.isSmallerThanValue(now.subtract(const Duration(days: 730)))))
            .go();
        for (final e in pending.entries) {
          await _db
              .into(_db.reminderLog)
              .insertOnConflictUpdate(ReminderLogCompanion.insert(key: e.key, fireAt: e.value));
        }
      });
}
