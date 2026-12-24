import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/state/garage_cubit.dart';
import 'package:torque/state/user_cubit.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/profile/profile_screen.dart';
import 'package:torque/ui/profile/profile_view_model.dart';

import '../fakes/in_memory_repositories.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  group('view model', () {
    ProfileViewModel? build(User? user, {List<Vehicle>? vehicles}) => ProfileViewModel.from(
          user: UserState(user: user, loaded: true),
          garage: GarageState(loaded: true, vehicles: vehicles ?? data.vehicles),
        );

    test('formats the sample user', () {
      final m = build(data.user)!;
      expect(m.initials, 'EO');
      expect(m.contactLine, 'edith@example.com · Austin, TX');
      expect(m.leadLabel, '1,000 mi / 30 days');
      expect(m.recallLabel, 'Weekly, by model');
      expect(m.pushEnabled, isTrue);
      expect(m.vehicles.map((v) => v.title), ['2020 Mazda MX-5 RF', '2023 Hyundai Ioniq 5']);
      expect(m.vehicles.map((v) => v.tag), ['Gas', 'EV']);
      expect(m.vehicles.first.subtitle, '41,200 mi · OBD-II');
    });

    test('metric units convert distances', () {
      final m = build(data.user.copyWith(unitSystem: UnitSystem.metric))!;
      expect(m.leadLabel, '1,609 km / 30 days');
      expect(m.vehicles.first.subtitle, '66,305 km · OBD-II');
    });

    test('missing email and city leave the contact line empty; no user gives null', () {
      expect(build(const User(id: 'u', name: 'A'))!.contactLine, '');
      expect(build(null), isNull);
    });
  });

  Widget app(InMemoryRepositories repos) => AppScope(
        repositories: repos,
        child: MaterialApp(
          theme: buildTorqueTheme(),
          home: const AppShell(pages: {ShellTab.profile: ProfileScreen()}),
        ),
      );

  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
  }

  Future<UserCubit> openProfile(WidgetTester t, {InMemoryRepositories? repos}) async {
    t.view.physicalSize = const Size(390, 1800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(app(repos ?? InMemoryRepositories(data)));
    await settle(t);
    await t.tap(find.text('Profile').last);
    await t.pumpAndSettle();
    return BlocProvider.of<UserCubit>(t.element(find.byType(ProfileScreen)));
  }

  testWidgets('shows the profile, vehicles and reminders', (t) async {
    await openProfile(t);
    expect(find.text('EO'), findsOneWidget);
    expect(find.text('Edith Okafor'), findsOneWidget);
    expect(find.text('edith@example.com · Austin, TX'), findsOneWidget);
    expect(find.text('2020 Mazda MX-5 RF'), findsOneWidget);
    expect(find.text('1,000 mi / 30 days'), findsOneWidget);
    expect(find.text('+ Add'), findsOneWidget);
  });

  testWidgets('push toggle and unit switch persist', (t) async {
    final cubit = await openProfile(t);

    await t.tap(find.byType(Switch));
    await t.pumpAndSettle();
    expect(cubit.state.reminders.pushEnabled, isFalse);

    await t.tap(find.text('km · °C'));
    await t.pumpAndSettle();
    expect(cubit.state.unitSystem, UnitSystem.metric);
    expect(find.text('66,305 km · OBD-II'), findsOneWidget);
    expect(find.text('1,609 km / 30 days'), findsOneWidget);
  });

  testWidgets('edit profile saves, can clear fields, and validates', (t) async {
    final cubit = await openProfile(t);

    await t.tap(find.text('Edit'));
    await t.pumpAndSettle();
    await t.enterText(find.widgetWithText(TextField, 'Name'), '   ');
    await t.tap(find.text('Save'));
    await t.pump();
    expect(find.text('Enter your name.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Name'), 'Edith O.');
    await t.enterText(find.widgetWithText(TextField, 'Email (optional)'), 'nope');
    await t.tap(find.text('Save'));
    await t.pump();
    expect(find.text('Enter a valid email, or leave it blank.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Email (optional)'), '');
    await t.enterText(find.widgetWithText(TextField, 'City (optional)'), '');
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();

    expect(cubit.state.user!.name, 'Edith O.');
    expect(cubit.state.user!.email, isNull);
    expect(cubit.state.user!.city, isNull);
    expect(cubit.state.user!.unitSystem, data.user.unitSystem); // untouched
    expect(find.text('Edith O.'), findsOneWidget);
  });

  testWidgets('reminder lead time edits in the display unit', (t) async {
    final cubit = await openProfile(t);

    await t.tap(find.text('Remind me ahead by'));
    await t.pumpAndSettle();
    await t.enterText(find.widgetWithText(TextField, 'Distance (mi)'), '0');
    await t.tap(find.text('Save'));
    await t.pump();
    expect(find.text('Enter whole numbers greater than zero.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Distance (mi)'), '1,500');
    await t.enterText(find.widgetWithText(TextField, 'Days'), '45');
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();

    expect(cubit.state.reminders.leadDistanceMiles, 1500);
    expect(cubit.state.reminders.leadTime, const Duration(days: 45));
    expect(find.text('1,500 mi / 45 days'), findsOneWidget);
  });

  testWidgets('no profile shows a message', (t) async {
    await openProfile(t, repos: InMemoryRepositories.empty());
    expect(find.textContaining('No profile yet'), findsOneWidget);
  });
}
