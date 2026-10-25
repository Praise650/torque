import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'data/db/app_database.dart';
import 'data/repositories/repositories.dart';
import 'data/seed.dart';
import 'state/app_scope.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repositories = Repositories(AppDatabase());
  // Debug builds start empty, like a first launch. To develop against sample
  // data: flutter run --dart-define=SEED_SAMPLE_DATA=true
  if (kDebugMode && const bool.fromEnvironment('SEED_SAMPLE_DATA')) {
    await seedIfEmpty(repositories);
  }
  runApp(AppScope(repositories: repositories, child: const TorqueApp()));
}
