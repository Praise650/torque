import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/state/garage_cubit.dart';
import 'package:torque/state/schedule_cubit.dart';
import 'package:torque/state/user_cubit.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/format.dart';
import 'package:torque/ui/schedule/schedule_screen.dart';
import 'package:torque/ui/schedule/schedule_view_model.dart';
import 'package:torque/domain/units.dart';

import '../fakes/in_memory_repositories.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  group('format helpers', () {
    const units = Units(UnitSystem.imperial);
    ItemStatus status({int? miles, int? days, double? dp, double? tp}) => ItemStatus(
          status: ServiceStatus.overdue,
          remainingMiles: miles,
          remainingDays: days,
          distanceProgress: dp,
          timeProgress: tp,
        );

    test('overdueTag reports the worse dimension', () {
      expect(overdueTag(status(days: -41, tp: 1.2), units), '+41 d');
      expect(overdueTag(status(miles: -312, dp: 1.06), units), '+312 mi');
      expect(overdueTag(status(miles: -100, days: -10, dp: 1.02, tp: 1.06), units), '+10 d');
    });

    test('duration, money and date', () {
      expect(formatDuration(const Duration(days: 730)), '24 mo');
      expect(formatDuration(const Duration(days: 180)), '6 mo');
      expect(formatDuration(const Duration(days: 45)), '45 d');
      expect(formatMoney(8900), r'$89.00');
      expect(formatMoney(123405), r'$1,234.05');
      expect(formatDate(DateTime(2026, 3, 3)), 'Mar 3, 2026');
    });
  });

  group('view model', () {
    ScheduleViewModel build({String? vehicleId}) {
      final mx5 = data.mx5;
      final reminders = const ReminderSettings();
      final entries = deriveEntries(
        items: data.mx5Schedule,
        vehiclesById: {mx5.id: mx5},
        shelf: data.parts,
        reminders: reminders,
        today: data.today,
      );
      return ScheduleViewModel.from(
        garage: GarageState(loaded: true, vehicles: [mx5], selectedId: mx5.id),
        schedule: ScheduleState(loaded: true, entries: entries),
        user: const UserState(),
        guides: {for (final g in data.guides) g.id: g},
      )!;
    }

    test('groups by status with the oil change overdue first', () {
      final m = build();
      expect(m.overdueTitle, startsWith('Overdue · '));
      expect(m.overdue.first.title, 'Engine oil & filter');
      expect(m.overdue.first.tag, CardTag.overdueBy);
      expect(m.overdue.first.showActions, isTrue);
      expect(m.overdue.first.bars, hasLength(1));
      expect(m.overdue.first.guideLine, startsWith('DIY guide · '));
      expect(m.soonTitle, 'Due within 1,000 mi / 30 days');
      expect(m.soon.every((c) => !c.showActions), isTrue);
    });

    test('due-soon cards show a bar per interval', () {
      final m = build();
      for (final c in m.soon) {
        expect(c.bars.length, inInclusiveRange(1, 2));
        expect(c.bars.every((b) => b.trailing.endsWith('left')), isTrue);
      }
    });

    test('no vehicle gives no model', () {
      expect(
        ScheduleViewModel.from(
          garage: const GarageState(loaded: true),
          schedule: const ScheduleState(loaded: true),
          user: const UserState(),
        ),
        isNull,
      );
    });
  });

  Widget app(InMemoryRepositories repos) => AppScope(
        repositories: repos,
        child: MaterialApp(
          theme: buildTorqueTheme(),
          home: const AppShell(pages: {ShellTab.schedule: ScheduleScreen()}),
        ),
      );

  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
  }

  testWidgets('Schedule tab shows overdue card, switches segments', (t) async {
    t.view.physicalSize = const Size(390, 1600);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);

    await t.pumpWidget(app(InMemoryRepositories(data)));
    await settle(t);
    await t.tap(find.text('Schedule').last);
    await settle(t);

    expect(find.text('Engine oil & filter'), findsOneWidget);
    expect(find.text('Log as done'), findsOneWidget);
    expect(find.text('Find a shop'), findsOneWidget);
    expect(find.text('LATER'), findsOneWidget);

    await t.tap(find.text('Plan'));
    await t.pump();
    expect(find.text('Log as done'), findsNothing);
    expect(find.textContaining('Last done'), findsWidgets);

    await t.tap(find.text('History'));
    await t.pump();
    expect(find.textContaining('Last done'), findsNothing);
  });

  testWidgets('empty garage shows the no-vehicle message', (t) async {
    await t.pumpWidget(app(InMemoryRepositories.empty()));
    await settle(t);
    await t.tap(find.text('Schedule').last);
    await settle(t);
    expect(find.text('Add a vehicle to see its maintenance schedule.'), findsOneWidget);
  });
}
