import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/domain/units.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/guide/guide_page.dart';
import 'package:torque/ui/parts/parts_screen.dart';

import '../fakes/in_memory_repositories.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  group('GuideView', () {
    Widget view({required bool saved, ValueChanged<bool>? onToggle}) => MaterialApp(
          theme: buildTorqueTheme(),
          home: GuideView(
            guide: data.guides.first,
            units: const Units(UnitSystem.imperial),
            saved: saved,
            onToggleSaved: onToggle,
          ),
        );

    testWidgets('the bookmark asks for the opposite of its state', (t) async {
      final calls = <bool>[];
      await t.pumpWidget(view(saved: false, onToggle: calls.add));
      await t.tap(find.byTooltip('Save guide'));
      await t.pumpWidget(view(saved: true, onToggle: calls.add));
      await t.tap(find.byTooltip('Remove from saved'));
      expect(calls, [true, false]);
    });

    testWidgets('no bookmark without a handler', (t) async {
      await t.pumpWidget(view(saved: false));
      expect(find.byTooltip('Save guide'), findsNothing);
      expect(find.byTooltip('Back'), findsOneWidget);
    });
  });

  late InMemoryRepositories repos;

  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
  }

  Future<void> openParts(WidgetTester t) async {
    t.view.physicalSize = const Size(390, 2400);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    repos = InMemoryRepositories(data);
    // A second guide, so "Saved" and "All guides" can be told apart.
    await repos.guides.upsert(const Guide(id: 'g-brakes', title: 'Brake pad swap', duration: Duration(minutes: 90)));
    await t.pumpWidget(AppScope(
      repositories: repos,
      child: MaterialApp(
        theme: buildTorqueTheme(),
        home: const AppShell(pages: {ShellTab.parts: PartsScreen()}),
      ),
    ));
    await settle(t);
    await t.tap(find.text('Parts & DIY').last);
    await settle(t);
    await t.tap(find.text('Guides'));
    await settle(t);
  }

  testWidgets('saving a guide puts it under Saved, and unsaving takes it back', (t) async {
    final semantics = t.ensureSemantics();
    await openParts(t);
    expect(find.textContaining('SAVED'), findsNothing);
    expect(find.byTooltip('Saved'), findsNothing);

    await t.tap(find.text('Brake pad swap'));
    await t.pumpAndSettle();
    await t.tap(find.byTooltip('Save guide'));
    await settle(t);
    expect(find.byTooltip('Remove from saved'), findsOneWidget); // button flipped

    await t.tap(find.byTooltip('Back'));
    await t.pumpAndSettle();
    expect(find.text('SAVED · 1'), findsOneWidget);
    expect(find.text('ALL GUIDES'), findsOneWidget);
    // Saved comes first.
    expect(t.getTopLeft(find.text('Brake pad swap')).dy, lessThan(t.getTopLeft(find.text('Engine oil & filter change')).dy));
    expect(find.bySemanticsLabel(RegExp(r'Saved$')), findsWidgets);

    await t.tap(find.text('Brake pad swap'));
    await t.pumpAndSettle();
    await t.tap(find.byTooltip('Remove from saved'));
    await settle(t);
    await t.tap(find.byTooltip('Back'));
    await t.pumpAndSettle();
    expect(find.textContaining('SAVED'), findsNothing);
    expect(find.text('Brake pad swap'), findsOneWidget); // still listed
    semantics.dispose();
  });

  testWidgets('with every guide saved there is no "All guides" heading', (t) async {
    await openParts(t);
    await repos.guides.setSaved('g-oil', true);
    await repos.guides.setSaved('g-brakes', true);
    await settle(t);
    expect(find.text('SAVED · 2'), findsOneWidget);
    expect(find.text('ALL GUIDES'), findsNothing);
  });
}
