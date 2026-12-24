import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/garage/garage_screen.dart';

import '../fakes/in_memory_repositories.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  Widget app(InMemoryRepositories repos) => AppScope(
        repositories: repos,
        child: MaterialApp(
          theme: buildTorqueTheme(),
          home: AppShell(pages: {ShellTab.garage: GarageScreen(now: () => data.today)}),
        ),
      );

  /// Stream chains (combineLatest, switchMap) need a few microtask turns.
  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
  }

  testWidgets('shows seeded data, switches vehicle, jumps to Schedule', (t) async {
    t.view.physicalSize = const Size(390, 1400);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);

    await t.pumpWidget(app(InMemoryRepositories(data)));
    await settle(t);

    expect(find.text('41,200'), findsOneWidget);
    expect(find.text('2020 Mazda MX-5 RF · Grand Touring'), findsOneWidget);
    expect(find.text('Model recall · NHTSA 24V-118'), findsOneWidget);
    expect(find.text('Overdue'), findsOneWidget);

    await t.tap(find.text('Ioniq 5'));
    await settle(t);
    expect(find.text('2023 Hyundai Ioniq 5 · SEL AWD'), findsOneWidget);
    expect(find.text('12,400'), findsOneWidget);
    expect(find.textContaining('NHTSA'), findsNothing);
    expect(find.textContaining('Engine oil'), findsNothing);

    // The "Schedule" link switches to the Schedule tab (a placeholder for now).
    await t.tap(find.text('Schedule').first);
    await t.pump();
    expect(find.text('Next up'), findsNothing);
  });

  testWidgets('empty garage', (t) async {
    await t.pumpWidget(app(InMemoryRepositories.empty()));
    await settle(t);
    expect(find.text('Your garage is empty'), findsOneWidget);
  });
}
