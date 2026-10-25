import 'dart:ffi';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:sqlite3/open.dart';
import 'package:torque/data/db/app_database.dart';
import 'package:torque/data/repositories/repositories.dart';

/// In-memory database for tests. Hosts that only ship the versioned
/// libsqlite3.so.0 (no dev symlink) are handled here.
AppDatabase openTestDb() {
  if (Platform.isLinux) {
    open.overrideFor(OperatingSystem.linux, () {
      for (final name in ['libsqlite3.so', 'libsqlite3.so.0']) {
        try {
          return DynamicLibrary.open(name);
        } catch (_) {}
      }
      throw StateError('No system libsqlite3 found');
    });
  }
  return AppDatabase(NativeDatabase.memory());
}

({AppDatabase db, Repositories repos}) openTestRepos() {
  final db = openTestDb();
  return (db: db, repos: Repositories(db));
}
