import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:rxdart/rxdart.dart';

import '../../domain/models/enums.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Users,
    Vehicles,
    OdometerReadings,
    Mods,
    ModTemplates,
    ServiceItems,
    ServiceItemParts,
    ServiceLogEntries,
    ServiceLogItems,
    ServiceLogReceipts,
    Parts,
    PartVehicles,
    PartOrders,
    Recalls,
    RecallChecks,
    Guides,
    SavedGuides,
    ReminderLog,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'torque'));

  /// Emits `load()` now and again after every write to any of [tables].
  /// Used for multi-table reads; unlike `customSelect(...).watch()` it does
  /// not depend on query-result equality, so each write always re-emits.
  Stream<T> watchTables<T>(Set<TableInfo> tables, Future<T> Function() load) =>
      tableUpdates(
        TableUpdateQuery.onAllTables(tables),
      ).map<void>((_) {}).startWith(null).asyncMap((_) => load());

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      // v2: reminder log.
      if (from < 2) await m.createTable(reminderLog);
      // v3: part orders.
      if (from < 3) await m.createTable(partOrders);
      // v4: saved guides.
      if (from < 4) await m.createTable(savedGuides);
      // v5: recall details and last-checked times.
      if (from < 5) {
        await m.createTable(recallChecks);
        await m.addColumn(recalls, recalls.component);
        await m.addColumn(recalls, recalls.consequence);
        await m.addColumn(recalls, recalls.remedy);
        await m.addColumn(recalls, recalls.parkIt);
        await m.addColumn(recalls, recalls.parkOutside);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
