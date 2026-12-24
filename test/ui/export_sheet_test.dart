import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torque/data/export/history_pdf.dart';
import 'package:torque/data/repositories/repositories.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/file_sharer.dart';
import 'package:torque/domain/history_export.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/domain/units.dart';
import 'package:torque/state/user_cubit.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/profile/export_sheet.dart';

import '../fakes/in_memory_repositories.dart';

class _Sharer implements FileSharer {
  bool works = true;
  final shared = <(String, String, Uint8List)>[];

  @override
  Future<bool> share(Uint8List bytes, {required String name, required String mimeType, Rect? origin}) async {
    shared.add((name, mimeType, bytes));
    return works;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final data = SampleData();
  final car = data.vehicles.first;

  ServiceLogEntry entry({String? notes}) => ServiceLogEntry(
        id: 'e',
        vehicleId: car.id,
        date: DateTime(2026, 3, 9),
        mileage: 1000,
        serviceItemIds: [data.mx5Schedule.first.id],
        notes: notes,
      );

  // Stream.first completes on the real event loop, not the tester's fake one.
  Future<void> choose(WidgetTester t, String format) async {
    await t.tap(find.text(format));
    for (var i = 0; i < 5; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await t.pump();
    }
  }

  Future<_Sharer> pump(WidgetTester t, InMemoryRepositories repos) async {
    final sharer = _Sharer();
    await t.pumpWidget(MultiRepositoryProvider(
      providers: [
        RepositoryProvider<Repositories>.value(value: repos),
        RepositoryProvider<FileSharer>.value(value: sharer),
      ],
      child: BlocProvider(
        create: (_) => UserCubit(repos.users),
        child: MaterialApp(
          theme: buildTorqueTheme(),
          home: Scaffold(body: ExportSheet(now: () => DateTime(2026, 10, 8))),
        ),
      ),
    ));
    await t.pump();
    return sharer;
  }

  testWidgets('shares the log as CSV', (t) async {
    final repos = InMemoryRepositories(data);
    await repos.services.logService(entry());
    final sharer = await pump(t, repos);
    await choose(t, 'CSV spreadsheet');
    final (name, type, bytes) = sharer.shared.single;
    expect((name, type), ('service-history-2026-10-08.csv', 'text/csv'));
    expect(utf8.decode(bytes), contains(car.vin));
  });

  testWidgets('says when there is nothing to export', (t) async {
    final sharer = await pump(t, InMemoryRepositories(data));
    await choose(t, 'PDF document');
    expect(sharer.shared, isEmpty);
    expect(find.textContaining('nothing to export'), findsOneWidget);
  });

  testWidgets('says when the device cannot share', (t) async {
    final repos = InMemoryRepositories(data);
    await repos.services.logService(entry());
    final sharer = await pump(t, repos);
    sharer.works = false;
    await choose(t, 'CSV spreadsheet');
    expect(find.textContaining('couldn’t share'), findsOneWidget);
  });

  test('builds a PDF, even with notes longer than a page', () async {
    final history = buildHistory(car, [entry(notes: 'Long note. ' * 2000)], data.mx5Schedule);
    final bytes = await historyPdf([history], const Units(UnitSystem.imperial), today: DateTime(2026, 10, 8));
    expect(ascii.decode(bytes.sublist(0, 5)), '%PDF-');
  });
}
