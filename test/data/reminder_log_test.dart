import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:torque/data/db/app_database.dart';
import 'package:torque/data/repositories/repositories.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';

import 'test_db.dart';

/// Removes what schema v5 added.
void dropV5(Database raw) {
  raw.execute('DROP TABLE recall_checks');
  for (final c in ['component', 'consequence', 'remedy', 'park_it', 'park_outside']) {
    raw.execute('ALTER TABLE recalls DROP COLUMN $c');
  }
}

void main() {
  final now = DateTime(2026, 10, 8, 12);

  group('ReminderLogRepository', () {
    late var env = openTestRepos();
    setUp(() => env = openTestRepos());
    tearDown(() => env.db.close());

    test('only reminders whose time has passed count as sent', () async {
      final log = env.repos.reminderLog;
      await log.replacePending({
        'past': now.subtract(const Duration(hours: 1)),
        'now': now,
        'later': now.add(const Duration(days: 3)),
      }, now: now);
      expect(await log.sentKeys(now), {'past', 'now'});
    });

    test('replacing pending rebuilds the future and keeps what was sent', () async {
      final log = env.repos.reminderLog;
      await log.replacePending({'sent': now.subtract(const Duration(days: 1)), 'old-plan': now.add(const Duration(days: 5))}, now: now);

      await log.replacePending({'new-plan': now.add(const Duration(days: 9))}, now: now);

      expect(await log.sentKeys(now), {'sent'});
      // 'old-plan' is gone: it only shows up as sent once its time passes, and it was dropped.
      expect(await log.sentKeys(now.add(const Duration(days: 30))), {'sent', 'new-plan'});
    });

    test('re-saving the same key updates it', () async {
      final log = env.repos.reminderLog;
      await log.replacePending({'k': now.add(const Duration(days: 2))}, now: now);
      await log.replacePending({'k': now.add(const Duration(days: 4))}, now: now);
      expect(await log.sentKeys(now.add(const Duration(days: 3))), isEmpty);
      expect(await log.sentKeys(now.add(const Duration(days: 5))), {'k'});
    });

    test('sent reminders are forgotten after two years', () async {
      final log = env.repos.reminderLog;
      await log.replacePending({'ancient': now.subtract(const Duration(days: 800)), 'recent': now.subtract(const Duration(days: 30))}, now: now);
      await log.replacePending({}, now: now);
      expect(await log.sentKeys(now), {'recent'});
    });
  });

  test('upgrading a v1 database adds the reminder log and keeps existing data', () async {
    openTestDb().close(); // installs the sqlite3 library override for this host
    final dir = await Directory.systemTemp.createTemp('torque_migration');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/torque.sqlite');

    // A current database with a user saved, as an install would have it.
    var db = AppDatabase(NativeDatabase(file));
    await Repositories(db).users.save(SampleData().user);
    await db.close();

    // Turn it back into what v1 looked like: no reminder table, version 1.
    final raw = sqlite3.open(file.path);
    raw.execute('DROP TABLE reminder_log');
    raw.execute('DROP TABLE part_orders');
    raw.execute('DROP TABLE saved_guides');
    dropV5(raw);
    raw.execute('PRAGMA user_version = 1');
    raw.dispose();

    db = AppDatabase(NativeDatabase(file));
    addTearDown(db.close);
    final repos = Repositories(db);
    expect((await repos.users.watch().first)!.name, SampleData().user.name); // data survived
    await repos.reminderLog.replacePending({'k': now}, now: now);
    expect(await repos.reminderLog.sentKeys(now), {'k'}); // new table works
  });

  test('upgrading a v2 database adds orders and keeps the reminder log', () async {
    openTestDb().close();
    final dir = await Directory.systemTemp.createTemp('torque_migration_v2');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/torque.sqlite');

    var db = AppDatabase(NativeDatabase(file));
    final first = Repositories(db);
    await first.users.save(SampleData().user);
    await first.reminderLog.replacePending({'k': now}, now: now);
    await db.close();

    final raw = sqlite3.open(file.path);
    raw.execute('DROP TABLE part_orders');
    raw.execute('DROP TABLE saved_guides');
    dropV5(raw);
    raw.execute('PRAGMA user_version = 2');
    raw.dispose();

    db = AppDatabase(NativeDatabase(file));
    addTearDown(db.close);
    final repos = Repositories(db);
    expect(await repos.reminderLog.sentKeys(now), {'k'}); // v2 data survived
    await repos.orders.upsert(PartOrder(id: 'o', partName: 'Oil', quantity: 1, orderedOn: now));
    expect((await repos.orders.watchAll().first).single.id, 'o'); // new table works
  });

  test('upgrading a v3 database adds saved guides and keeps orders', () async {
    openTestDb().close();
    final dir = await Directory.systemTemp.createTemp('torque_migration_v3');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/torque.sqlite');

    var db = AppDatabase(NativeDatabase(file));
    await Repositories(db).orders.upsert(PartOrder(id: 'o', partName: 'Oil', quantity: 1, orderedOn: now));
    await db.close();

    final raw = sqlite3.open(file.path);
    raw.execute('DROP TABLE saved_guides');
    dropV5(raw);
    raw.execute('PRAGMA user_version = 3');
    raw.dispose();

    db = AppDatabase(NativeDatabase(file));
    addTearDown(db.close);
    final repos = Repositories(db);
    expect((await repos.orders.watchAll().first).single.id, 'o'); // v3 data survived
    await repos.guides.setSaved('g', true);
    expect(await repos.guides.watchSavedIds().first, {'g'}); // new table works
  });

  test('upgrading a v4 database keeps recalls and adds their details', () async {
    openTestDb().close();
    final dir = await Directory.systemTemp.createTemp('torque_migration_v4');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/torque.sqlite');

    var db = AppDatabase(NativeDatabase(file));
    final first = Repositories(db);
    final car = SampleData().vehicles.first;
    await first.vehicles.upsert(car);
    await first.recalls.replaceForVehicle(car.id, [Recall(campaignId: 'c', vehicleId: car.id, summary: 's')]);
    await db.close();

    final raw = sqlite3.open(file.path);
    dropV5(raw);
    raw.execute('PRAGMA user_version = 4');
    raw.dispose();

    db = AppDatabase(NativeDatabase(file));
    addTearDown(db.close);
    final repos = Repositories(db);
    final kept = (await repos.recalls.watch(car.id).first).single;
    expect((kept.summary, kept.parkIt, kept.remedy), ('s', false, null));
    await repos.recalls.saveLookup(car.id, const [], at: now);
    expect(await repos.recalls.watchCheckedAt().first, {car.id: now});
  });
}
