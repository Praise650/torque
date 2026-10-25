import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/domain/units.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/format.dart';
import 'package:torque/ui/parts/parts_screen.dart';

import '../fakes/in_memory_repositories.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  test('formatTorque follows the unit system', () {
    const drain = TorqueSpec('Drain plug', 39);
    expect(formatTorque(drain, const Units(UnitSystem.imperial)), '29 ft·lb');
    expect(formatTorque(drain, const Units(UnitSystem.metric)), '39 N·m');
  });

  Future<void> openGuide(WidgetTester t) async {
    t.view.physicalSize = const Size(390, 1800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(AppScope(
      repositories: InMemoryRepositories(data),
      child: MaterialApp(
        theme: buildTorqueTheme(),
        home: const AppShell(pages: {ShellTab.parts: PartsScreen()}),
      ),
    ));
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
    await t.tap(find.text('Parts & DIY').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Engine oil & filter change'));
    await t.pumpAndSettle();
  }

  testWidgets('guide shows specs, tools and steps; Next advances', (t) async {
    await openGuide(t);

    expect(find.text('Engine oil & filter change'), findsOneWidget);
    expect(find.text('ND2 · 2.0 SKYACTIV-G'), findsOneWidget); // uppercased by the label style
    expect(find.text('45 min · Easy · 4 steps'), findsOneWidget);
    expect(find.text('29 ft·lb'), findsOneWidget);
    expect(find.text('Torque wrench'), findsOneWidget);
    expect(find.text('Step 1 of 4'), findsOneWidget);

    await t.tap(find.text('Next step'));
    await t.pump();
    expect(find.text('Step 2 of 4'), findsOneWidget);

    // Tapping the step counter goes back one step.
    await t.tap(find.text('Step 2 of 4'));
    await t.pump();
    expect(find.text('Step 1 of 4'), findsOneWidget);

    // Tapping a step jumps to it.
    await t.tap(find.text('Refill and check level'));
    await t.pump();
    expect(find.text('Step 4 of 4'), findsOneWidget);
  });

  testWidgets('last step offers to log the linked service', (t) async {
    await openGuide(t);

    await t.tap(find.text('Refill and check level'));
    await t.pump();
    expect(find.text('Log this service'), findsOneWidget);

    await t.tap(find.text('Log this service'));
    await t.pumpAndSettle();
    expect(find.text('Log service'), findsOneWidget);
    expect(find.text('Log 1 service'), findsOneWidget); // oil change preselected

    // Closing the form returns to Parts, not the guide.
    await t.tap(find.byTooltip('Close'));
    await t.pumpAndSettle();
    expect(find.text('Shelf · 3'), findsOneWidget);
  });

  testWidgets('back button returns to the shelf', (t) async {
    await openGuide(t);
    await t.tap(find.byTooltip('Back'));
    await t.pumpAndSettle();
    expect(find.text('Shelf · 3'), findsOneWidget);
  });
}
