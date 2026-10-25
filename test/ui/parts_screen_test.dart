import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/state/garage_cubit.dart';
import 'package:torque/state/parts_cubit.dart';
import 'package:torque/state/schedule_cubit.dart';
import 'package:torque/state/user_cubit.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/parts/parts_screen.dart';
import 'package:torque/ui/parts/parts_view_model.dart';

import '../fakes/in_memory_repositories.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  group('view model', () {
    PartsState partsState() {
      final entries = deriveEntries(
        items: [...data.mx5Schedule, ...data.ioniq5Schedule],
        vehiclesById: {for (final v in data.vehicles) v.id: v},
        shelf: data.parts,
        reminders: const ReminderSettings(),
        today: data.today,
      );
      return PartsState(
        loaded: true,
        shelf: data.parts,
        entries: [for (final e in entries) if (e.item.parts.isNotEmpty) e],
        vehicles: data.vehicles,
        needsRestock: partsNeedingRestock(
          itemStatuses: {for (final e in entries) e.item: e.status.status},
          shelf: data.parts,
        ),
      );
    }

    PartsViewModel build({String? filter, List<Guide>? guides}) => PartsViewModel.from(
          parts: partsState(),
          garage: GarageState(loaded: true, vehicles: data.vehicles, selectedId: 'v-mx5'),
          user: const UserState(),
          guides: guides ?? data.guides,
          vehicleFilter: filter,
        );

    test('restock row explains why', () {
      final m = build();
      expect(m.restock, hasLength(1));
      expect(m.restock.single.quantity, 0);
      expect(m.restock.single.title, 'Oil filter · PE01-14-302A');
      expect(m.restock.single.subtitle, 'Need 1 for Engine oil & filter (overdue)');
    });

    test('reserved group lists the service parts with OK / Short', () {
      final g = build().reserved.single;
      expect(g.title, startsWith('Reserved for Engine oil & filter · MX-5 RF · overdue'));
      expect(g.rows.map((r) => (r.title, r.short)), [
        ('Mobil 1 0W-20 · jug', false),
        ('Oil filter', true),
      ]);
    });

    test('unreserved parts land under "On the shelf"', () {
      expect(build().other.map((r) => r.title), ['Cabin air filter']);
    });

    test('vehicle filter narrows parts, groups and guides', () {
      final ioniq = build(filter: 'v-ioniq5');
      expect(ioniq.shelfCount, 1);
      expect(ioniq.restock, isEmpty);
      expect(ioniq.reserved, isEmpty);
      expect(ioniq.guides, isEmpty);
      expect(ioniq.chips.where((c) => c.selected).single.label, 'Ioniq 5');

      final mx5 = build(filter: 'v-mx5');
      expect(mx5.shelfCount, 2);
      expect(mx5.guides, hasLength(1));
      expect(mx5.guides.single.partsLine, 'Missing: Oil filter');
      expect(mx5.reserved.single.title, isNot(contains('MX-5 RF'))); // car name only when mixed
    });
  });

  Widget app(InMemoryRepositories repos) => AppScope(
        repositories: repos,
        child: MaterialApp(
          theme: buildTorqueTheme(),
          home: const AppShell(pages: {ShellTab.parts: PartsScreen()}),
        ),
      );

  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
  }

  Future<void> openParts(WidgetTester t) async {
    t.view.physicalSize = const Size(390, 1800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(app(InMemoryRepositories(data)));
    await settle(t);
    await t.tap(find.text('Parts & DIY').last);
    await settle(t);
  }

  testWidgets('shelf shows restock, reservations and filter chips', (t) async {
    await openParts(t);

    expect(find.text('Shelf · 3'), findsOneWidget);
    expect(find.text('NEEDS RESTOCK · 1'), findsOneWidget);
    expect(find.text('Need 1 for Engine oil & filter (overdue)'), findsOneWidget);
    expect(find.text('Short'), findsOneWidget);
    expect(find.text('OK'), findsOneWidget);
    expect(find.text('Missing: Oil filter'), findsOneWidget);

    await t.tap(find.text('Ioniq 5'));
    await settle(t);
    expect(find.text('Shelf · 1'), findsOneWidget);
    expect(find.text('NEEDS RESTOCK · 1'), findsNothing);
    expect(find.text('Cabin air filter'), findsOneWidget);
  });

  testWidgets('editing a part updates quantity and clears the restock row', (t) async {
    await openParts(t);

    await t.tap(find.text('Oil filter · PE01-14-302A')); // restock tile
    await t.pumpAndSettle();
    expect(find.text('Edit part'), findsOneWidget);

    await t.tap(find.byTooltip('Increase quantity'));
    await t.pump();
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();

    expect(find.text('Edit part'), findsNothing);
    expect(find.text('NEEDS RESTOCK · 1'), findsNothing);
    expect(find.text('Short'), findsNothing);
  });

  testWidgets('adding a part puts it on the shelf; blank name is rejected', (t) async {
    await openParts(t);

    await t.tap(find.byTooltip('Add part'));
    await t.pumpAndSettle();
    await t.tap(find.text('Add to shelf'));
    await t.pump();
    expect(find.text('Give the part a name.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Name'), 'Wiper blades');
    await t.tap(find.text('Add to shelf'));
    await t.pumpAndSettle();

    expect(find.text('Shelf · 4'), findsOneWidget);
    expect(find.text('Wiper blades'), findsOneWidget);
  });

  testWidgets('deleting asks first and removes the part', (t) async {
    await openParts(t);

    await t.tap(find.text('Cabin air filter'));
    await t.pumpAndSettle();
    await t.tap(find.text('Delete'));
    await t.pumpAndSettle();
    expect(find.text('Delete Cabin air filter?'), findsOneWidget);

    await t.tap(find.text('Cancel'));
    await t.pumpAndSettle();
    expect(find.text('Shelf · 3'), findsOneWidget);

    await t.tap(find.text('Delete'));
    await t.pumpAndSettle();
    await t.tap(find.descendant(of: find.byType(AlertDialog), matching: find.text('Delete')));
    await t.pumpAndSettle();
    expect(find.text('Shelf · 2'), findsOneWidget);
  });

  testWidgets('Guides segment lists guides', (t) async {
    await openParts(t);
    await t.tap(find.text('Guides'));
    await t.pump();
    expect(find.text('Engine oil & filter change'), findsOneWidget);
    expect(find.text('45 min · Easy · 4 steps'), findsOneWidget);
  });

  testWidgets('empty shelf message', (t) async {
    t.view.physicalSize = const Size(390, 1800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(app(InMemoryRepositories.empty()));
    await settle(t);
    await t.tap(find.text('Parts & DIY').last);
    await t.pumpAndSettle();
    expect(find.textContaining('Your shelf is empty'), findsOneWidget);
  });
}
