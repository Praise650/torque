import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/state/garage_cubit.dart';
import 'package:torque/state/schedule_cubit.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/profile/profile_screen.dart';
import 'package:torque/ui/schedule/schedule_screen.dart';
import 'package:torque/ui/vehicle/vehicle_details_page.dart';
import 'package:torque/ui/vehicle/vehicle_details_view_model.dart';

import '../fakes/in_memory_repositories.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  group('view model', () {
    test('formats specs, ids and mods', () {
      final m = VehicleDetailsViewModel.from(data.mx5, UnitSystem.imperial);
      expect(m.title, '2020 Mazda MX-5 RF');
      expect(m.idLine, 'VIN JM1NDAM75L0100001 · TRQ 2020');
      final specs = {for (final c in m.specs) c.label: c.value};
      expect(specs['Engine'], '2.0L SKYACTIV-G · 181 hp');
      expect(specs['Engine oil'], '0W-20');
      expect(specs['Coolant'], '—');
      expect(specs['Pressure F / R'], '33 / 33 psi');
      expect(m.mods.single.title, 'Performance brake pads');
      expect(m.mods.single.subtitle, 'Installed at 39,800 mi · adds Brake pad check');
    });

    test('metric pressure; no plate and no pressure', () {
      expect(
        {for (final c in VehicleDetailsViewModel.from(data.mx5, UnitSystem.metric).specs) c.label: c.value}['Pressure F / R'],
        '228 / 228 kPa',
      );
      final m = VehicleDetailsViewModel.from(data.ioniq5, UnitSystem.imperial);
      expect(m.idLine, 'VIN KM8KRDAF5PU000001');
      expect(m.specs.last.value, '—');
      expect(m.mods, isEmpty);
    });
  });

  group('GarageCubit mods', () {
    Future<(GarageCubit, InMemoryRepositories)> cubit() async {
      final repos = InMemoryRepositories(data);
      final c = GarageCubit(vehicles: repos.vehicles, recalls: repos.recalls, services: repos.services);
      await c.stream.firstWhere((s) => s.loaded);
      return (c, repos);
    }

    Mod alignment() => Mod(
          id: 'mod-x',
          name: 'Coilovers',
          installedOn: DateTime(2026, 5, 1),
          installedAtMileage: 40000,
          scheduleAdditions: const [
            ServiceItemTemplate(
              key: 'alignment',
              name: 'Alignment',
              category: ServiceCategory.other,
              timeInterval: Duration(days: 720),
            ),
          ],
        );

    test('addMod stores the mod and its schedule item; removeMod undoes both', () async {
      final (c, repos) = await cubit();
      await c.addMod('v-mx5', alignment());
      await Future<void>.delayed(Duration.zero);

      expect(c.state.vehicles.firstWhere((v) => v.id == 'v-mx5').mods.map((m) => m.id), ['mod-pads', 'mod-x']);
      var items = await repos.services.watchItems('v-mx5').first;
      final added = items.firstWhere((i) => i.id == 'mod-x:alignment');
      expect(added.sourceModId, 'mod-x');
      expect(added.lastDoneMileage, 40000);

      await c.removeMod('v-mx5', 'mod-x');
      await Future<void>.delayed(Duration.zero);
      expect(c.state.vehicles.firstWhere((v) => v.id == 'v-mx5').mods.map((m) => m.id), ['mod-pads']);
      items = await repos.services.watchItems('v-mx5').first;
      expect(items.any((i) => i.id == 'mod-x:alignment'), isFalse);
      await c.close();
    });

    test('unknown vehicle or mod is a no-op', () async {
      final (c, _) = await cubit();
      await c.addMod('nope', alignment());
      await c.removeMod('v-mx5', 'nope');
      expect(c.state.vehicles.firstWhere((v) => v.id == 'v-mx5').mods, hasLength(1));
      await c.close();
    });
  });

  Widget app() => AppScope(
        repositories: InMemoryRepositories(data),
        child: MaterialApp(
          theme: buildTorqueTheme(),
          home: const AppShell(pages: {
            ShellTab.schedule: ScheduleScreen(),
            ShellTab.profile: ProfileScreen(),
          }),
        ),
      );

  Future<void> openDetails(WidgetTester t) async {
    t.view.physicalSize = const Size(390, 2000);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(app());
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
    await t.tap(find.text('Profile').last);
    await t.pumpAndSettle();
    await t.tap(find.text('2020 Mazda MX-5 RF'));
    await t.pumpAndSettle();
  }

  testWidgets('opens from Profile and shows specs and recent mods', (t) async {
    await openDetails(t);
    expect(find.text('VIN JM1NDAM75L0100001 · TRQ 2020'), findsOneWidget);
    expect(find.text('2.0L SKYACTIV-G · 181 hp'), findsOneWidget);
    expect(find.text('Mods · 1'), findsOneWidget);
    expect(find.text('Performance brake pads'), findsOneWidget);

    await t.tap(find.byTooltip('Back'));
    await t.pumpAndSettle();
    expect(find.text('Preferences'), findsOneWidget);
  });

  testWidgets('edit saves specs, can clear the plate, and validates pressure', (t) async {
    await openDetails(t);

    await t.tap(find.text('Edit'));
    await t.pumpAndSettle();
    await t.enterText(find.widgetWithText(TextField, 'Plate (optional)'), '');
    await t.enterText(find.widgetWithText(TextField, 'Coolant'), 'FL22');
    await t.enterText(find.widgetWithText(TextField, 'Front (psi)'), 'abc');
    await t.tap(find.text('Save'));
    await t.pump();
    expect(find.text('Enter tire pressures as whole numbers, or leave them blank.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Front (psi)'), '30');
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();

    expect(find.text('VIN JM1NDAM75L0100001'), findsOneWidget); // plate cleared
    expect(find.text('FL22'), findsOneWidget);
    expect(find.text('30 / 33 psi'), findsOneWidget);
    expect(find.text('Mods · 1'), findsOneWidget); // mods untouched by the edit
  });

  testWidgets('adding a mod adds its item to the Schedule; removing takes it away', (t) async {
    await openDetails(t);

    await t.tap(find.text('Mods · 1'));
    await t.pump();
    await t.tap(find.text('Add a mod'));
    await t.pumpAndSettle();

    await t.tap(find.text('Add mod'));
    await t.pump();
    expect(find.text('Name the mod.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Mod (e.g. Coilovers)'), 'Coilovers');
    await t.enterText(find.widgetWithText(TextField, 'Item (e.g. Alignment)'), 'Alignment');
    await t.tap(find.text('Add mod'));
    await t.pump();
    expect(find.text('Give the item a distance or time interval.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Or every (months)'), '24');
    await t.tap(find.text('Add mod'));
    await t.pumpAndSettle();

    expect(find.text('Mods · 2'), findsOneWidget);
    expect(find.textContaining('adds Alignment'), findsOneWidget);

    final schedule = BlocProvider.of<ScheduleCubit>(t.element(find.byType(VehicleDetailsView)));
    expect(schedule.state.entries.any((e) => e.item.name == 'Alignment'), isTrue);

    await t.tap(find.byTooltip('Remove Coilovers'));
    await t.pumpAndSettle();
    await t.tap(find.descendant(of: find.byType(AlertDialog), matching: find.text('Remove')));
    await t.pumpAndSettle();

    expect(find.text('Mods · 1'), findsOneWidget);
    expect(schedule.state.entries.any((e) => e.item.name == 'Alignment'), isFalse);
  });
}
