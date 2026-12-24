import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/domain/units.dart';
import 'package:torque/state/garage_cubit.dart';
import 'package:torque/state/schedule_cubit.dart';
import 'package:torque/state/user_cubit.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/format.dart';
import 'package:torque/ui/garage/garage_screen.dart';
import 'package:torque/ui/garage/garage_view_model.dart';

final data = SampleData();
final now = data.today;

GarageViewModel? build({
  String selected = 'v-mx5',
  bool recalls = true,
  List<ServiceItem>? items,
  List<Part>? parts,
  UnitSystem units = UnitSystem.imperial,
}) {
  final vehicles = data.vehicles;
  final v = vehicles.firstWhere((v) => v.id == selected);
  final schedule = ScheduleState(
    loaded: true,
    entries: deriveEntries(
      items: items ?? (selected == 'v-mx5' ? data.mx5Schedule : data.ioniq5Schedule),
      vehiclesById: {v.id: v},
      shelf: parts ?? data.parts,
      reminders: const ReminderSettings(),
      today: now,
    ),
  );
  return GarageViewModel.from(
    garage: GarageState(
      loaded: true,
      vehicles: vehicles,
      selectedId: selected,
      recalls: recalls ? data.recalls.where((r) => r.vehicleId == selected).toList() : const [],
    ),
    schedule: schedule,
    user: UserState(user: data.user.copyWith(unitSystem: units), loaded: true),
    now: now,
  );
}

Widget wrap(Widget child) => MaterialApp(theme: buildTorqueTheme(), home: Scaffold(body: child));

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('dueLine', () {
    const u = Units(UnitSystem.imperial);
    ItemStatus s({int? miles, int? days, ServiceStatus st = ServiceStatus.soon, double? dp, double? tp}) =>
        ItemStatus(status: st, remainingMiles: miles, remainingDays: days, distanceProgress: dp, timeProgress: tp);

    test('both dimensions', () => expect(dueLine(s(miles: 786, days: 23), u), 'In 786 mi or 23 days'));
    test('distance only, grouped', () => expect(dueLine(s(miles: 2310), u), 'In 2,310 mi'));
    test('singular day', () => expect(dueLine(s(days: 1), u), 'In 1 day'));
    test('overdue by time', () {
      expect(dueLine(s(miles: 3000, days: -41, st: ServiceStatus.overdue), u), 'Overdue 41 days');
    });
    test('overdue by distance', () {
      expect(dueLine(s(miles: -120, days: 50, st: ServiceStatus.overdue), u), 'Overdue 120 mi');
    });
    test('overdue on both shows the worse by progress', () {
      expect(
        dueLine(s(miles: -10, days: -40, st: ServiceStatus.overdue, dp: 1.01, tp: 1.2), u),
        'Overdue 40 days',
      );
    });
    test('metric', () => expect(dueLine(s(miles: 100), const Units(UnitSystem.metric)), 'In 161 km'));
  });

  test('formatAgo', () {
    final t = DateTime(2026, 1, 1, 12);
    expect(formatAgo(t.subtract(const Duration(seconds: 20)), t), 'just now');
    expect(formatAgo(t.subtract(const Duration(minutes: 12)), t), '12 min ago');
    expect(formatAgo(t.subtract(const Duration(hours: 3)), t), '3 h ago');
    expect(formatAgo(t.subtract(const Duration(days: 2)), t), '2 d ago');
  });

  group('view model', () {
    test('gas vehicle: hero, chips, sync, recall, next up', () {
      final m = build()!;
      expect(m.heroTitle, '2020 Mazda MX-5 RF · Grand Touring');
      expect(m.odometer, '41,200');
      expect(m.odometerUnit, 'mi');
      expect(m.syncLine, 'OBD-II · synced 12 min ago');
      expect(m.syncLive, isTrue);
      expect(m.chips.map((c) => c.label), ['MX-5 RF', 'Ioniq 5']);
      expect(m.chips.map((c) => c.selected), [true, false]);
      expect(m.recall!.title, 'Model recall · NHTSA 24V-118');
      expect(m.hasAlerts, isTrue);
      expect(m.nextUp, hasLength(3));
      expect(m.nextUp.first.title, 'Engine oil & filter · 0W-20 · 4.5 qt');
      expect(m.nextUp.first.status, ServiceStatus.overdue);
      expect(m.nextUp.first.trailing, NextUpTrailing.overdueTag);
      expect(m.nextUp.first.subtitle, startsWith('Overdue'));
    });

    test('stats: gas shows avg, oil life, due items', () {
      final m = build()!;
      expect(m.stats.map((s) => s.label), ['Avg / mo', 'Oil life', 'Due items']);
      expect(m.stats[0].value, '541 mi'); // 3200 mi over 180 days
      expect(m.stats[1].value, '0%'); // overdue clamps at 0
    });

    test('EV: no oil life; has recalls tile; "—" without history', () {
      final m = build(selected: 'v-ioniq5')!;
      expect(m.stats.map((s) => s.label), ['Avg / mo', 'Due items', 'Open recalls']);
      expect(m.stats.first.value, '—');
      expect(m.recall, isNull);
      expect(m.syncLine, 'Connected car'); // no lastSync recorded
    });

    test('no recall and nothing overdue: no alert dot', () {
      final fresh = data.mx5Schedule.map((i) => i.copyWith(lastDoneMileage: 41200, lastDoneDate: now)).toList();
      final m = build(recalls: false, items: fresh)!;
      expect(m.hasAlerts, isFalse);
      expect(m.recall, isNull);
    });

    test('"Parts ✓" appears for a due-soon item whose parts are on hand', () {
      final oil = data.mx5Schedule.firstWhere((i) => i.category == ServiceCategory.oil).copyWith(
            lastDoneMileage: 37000,
            lastDoneDate: now.subtract(const Duration(days: 100)),
          );
      final stocked = [
        for (final p in data.parts) p.copyWith(quantity: 3),
      ];
      final m = build(items: [oil], parts: stocked)!;
      expect(m.nextUp.single.status, ServiceStatus.soon);
      expect(m.nextUp.single.trailing, NextUpTrailing.partsOnHand);
    });

    test('metric units convert odometer and avg', () {
      final m = build(units: UnitSystem.metric)!;
      expect(m.odometer, '66,305');
      expect(m.odometerUnit, 'km');
      expect(m.stats.first.value, '871 km');
    });

    test('manual source reads "updated", with no live dot', () {
      final v = data.mx5.copyWith(odometerSource: OdometerSource.manual);
      final m = GarageViewModel.from(
        garage: GarageState(loaded: true, vehicles: [v], selectedId: v.id),
        schedule: const ScheduleState(loaded: true),
        user: const UserState(loaded: true),
        now: now,
      )!;
      expect(m.syncLine, 'Manual entry · updated 12 min ago');
      expect(m.syncLive, isFalse);
      expect(m.nextUp, isEmpty);
    });

    test('null when the garage is empty', () {
      expect(
        GarageViewModel.from(
          garage: const GarageState(loaded: true),
          schedule: const ScheduleState(loaded: true),
          user: const UserState(loaded: true),
          now: now,
        ),
        isNull,
      );
    });
  });

  group('GarageView', () {
    Future<void> pump(WidgetTester t, GarageViewModel m, {Map<String, dynamic>? calls}) async {
      t.view.physicalSize = const Size(390, 1200);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(wrap(GarageView(
        model: m,
        onSelectVehicle: (id) => calls?['select'] = id,
        onAddVehicle: () => calls?['add'] = true,
        onOpenRecall: () => calls?['recall'] = true,
        onOpenSchedule: () => calls?['schedule'] = true,
        onOpenItem: (id) => calls?['item'] = id,
      )));
    }

    testWidgets('renders the main content', (t) async {
      await pump(t, build()!);
      expect(find.text('MX-5 RF'), findsOneWidget);
      expect(find.text('41,200'), findsOneWidget);
      expect(find.text('2020 Mazda MX-5 RF · Grand Touring'), findsOneWidget);
      expect(find.text('OBD-II · synced 12 min ago'), findsOneWidget);
      expect(find.text('Model recall · NHTSA 24V-118'), findsOneWidget);
      expect(find.text('Next up'), findsOneWidget);
      expect(find.text('Overdue'), findsOneWidget);
      expect(find.text('Oil life'), findsOneWidget);
    });

    testWidgets('callbacks fire', (t) async {
      final calls = <String, dynamic>{};
      final m = build()!;
      await pump(t, m, calls: calls);

      await t.tap(find.text('Ioniq 5'));
      await t.tap(find.bySemanticsLabel('Add vehicle'));
      await t.tap(find.text('Model recall · NHTSA 24V-118'));
      await t.tap(find.text('Schedule'));
      await t.tap(find.text(m.nextUp.first.title));

      expect(calls['select'], 'v-ioniq5');
      expect(calls['add'], isTrue);
      expect(calls['recall'], isTrue);
      expect(calls['schedule'], isTrue);
      expect(calls['item'], m.nextUp.first.itemId);
    });

    testWidgets('no recall banner when there is none', (t) async {
      await pump(t, build(selected: 'v-ioniq5')!);
      expect(find.textContaining('NHTSA'), findsNothing);
    });

    testWidgets('empty schedule shows a message', (t) async {
      await pump(t, build(items: const [])!);
      expect(find.text('Nothing scheduled for this vehicle yet.'), findsOneWidget);
    });

    testWidgets('fits a narrow phone without overflow', (t) async {
      t.view.physicalSize = const Size(320, 700);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(wrap(GarageView(model: build()!)));
      expect(t.takeException(), isNull);
    });
  });
}
