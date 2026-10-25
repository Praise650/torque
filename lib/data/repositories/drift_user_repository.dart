import 'package:drift/drift.dart';

import '../../domain/domain.dart';
import '../../domain/repositories.dart';
import '../db/app_database.dart';
import 'mappers.dart';

/// Single local profile: the first row is the user.
class DriftUserRepository implements UserRepository {
  DriftUserRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<User?> watch() => (_db.select(_db.users)..limit(1))
      .watchSingleOrNull()
      .map((r) => r == null ? null : userFromRow(r));

  @override
  Future<void> save(User u) => _db
      .into(_db.users)
      .insertOnConflictUpdate(
        UsersCompanion.insert(
          id: u.id,
          name: u.name,
          email: Value(u.email),
          city: Value(u.city),
          unitSystem: u.unitSystem,
          pushEnabled: Value(u.reminders.pushEnabled),
          leadDistanceMiles: Value(u.reminders.leadDistanceMiles),
          leadTimeDays: Value(u.reminders.leadTime.inDays),
          quietHoursStartMinute: Value(u.reminders.quietHoursStartMinute),
          quietHoursEndMinute: Value(u.reminders.quietHoursEndMinute),
          recallCheckDays: Value(u.reminders.recallCheckInterval.inDays),
        ),
      );
}
