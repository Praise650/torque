import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/garage/garage_screen.dart';
import 'package:torque/ui/log_service/log_service_fab.dart';

import '../fakes/in_memory_repositories.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  Future<void> open(
    WidgetTester t, {
    TargetPlatform platform = TargetPlatform.android,
    InMemoryRepositories? repos,
    Size size = const Size(390, 844),
  }) async {
    t.view.physicalSize = size;
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(AppScope(
      repositories: repos ?? InMemoryRepositories(data),
      child: MaterialApp(
        theme: buildTorqueTheme().copyWith(platform: platform),
        home: AppShell(
          fabs: const {ShellTab.garage: LogServiceFab()},
          pages: {ShellTab.garage: GarageScreen(now: () => data.today)},
        ),
      ),
    ));
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
  }

  testWidgets('Android Garage has an extended "Log service" button above the nav bar', (t) async {
    await open(t);

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);
    expect(find.descendant(of: fab, matching: find.text('Log service')), findsOneWidget);

    final rect = t.getRect(fab);
    expect(rect.height, 56);
    expect(390 - rect.right, 20); // 20 from the right edge, as designed
    expect(rect.bottom, lessThanOrEqualTo(t.getTopLeft(find.byType(NavigationBar)).dy));

    await t.tap(fab);
    await t.pumpAndSettle();
    expect(find.text('Log service'), findsOneWidget); // the form's title; the FAB is covered
    expect(find.text('Select what was done'), findsOneWidget);
  });

  testWidgets('the button belongs to the Garage tab only', (t) async {
    await open(t);
    expect(find.byType(FloatingActionButton), findsOneWidget);

    await t.tap(find.text('Schedule').last);
    await t.pumpAndSettle();
    expect(find.byType(FloatingActionButton), findsNothing);

    await t.tap(find.text('Garage').last);
    await t.pumpAndSettle();
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });

  testWidgets('iOS has no floating button', (t) async {
    await open(t, platform: TargetPlatform.iOS);
    expect(find.byType(FloatingActionButton), findsNothing);
  });

  testWidgets('no vehicle, no button', (t) async {
    await open(t, repos: InMemoryRepositories.empty());
    expect(find.byType(FloatingActionButton), findsNothing);
  });

  testWidgets('the last "Next up" row clears the button when scrolled to the end', (t) async {
    await open(t, size: const Size(390, 640));
    await t.drag(find.byType(ListView).first, const Offset(0, -2000));
    await t.pumpAndSettle();

    final lastRow = t.getRect(find.descendant(of: find.byType(ListView), matching: find.byType(InkWell)).last);
    final fab = t.getRect(find.byType(FloatingActionButton));
    expect(lastRow.bottom, lessThanOrEqualTo(fab.top));
  });
}
