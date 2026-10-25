import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_gate.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/shell/reminder_routing.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/state/garage_cubit.dart';
import 'package:torque/state/reminder_cubit.dart';
import 'package:torque/state/user_cubit.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/garage/garage_screen.dart';
import 'package:torque/ui/log_service/log_service_page.dart';
import 'package:torque/ui/profile/profile_screen.dart';
import 'package:torque/ui/profile/profile_view_model.dart';
import 'package:torque/ui/schedule/schedule_screen.dart';

import '../fakes/fake_reminder_notifier.dart';
import '../fakes/in_memory_repositories.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  test('formatQuietHours and formatClock', () {
    expect(formatQuietHours(null, null), 'Off');
    expect(formatQuietHours(600, 600), 'Off');
    expect(formatQuietHours(22 * 60, 7 * 60), '22:00 – 07:00');
    expect(formatQuietHours(8 * 60 + 5, 17 * 60 + 30), '08:05 – 17:30');
    expect(formatClock(0), '00:00');
  });

  late FakeReminderNotifier notifier;

  Future<void> open(WidgetTester t, {FakeReminderNotifier? n, InMemoryRepositories? repos}) async {
    t.view.physicalSize = const Size(390, 1900);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    notifier = n ?? FakeReminderNotifier();
    await t.pumpWidget(AppScope(
      repositories: repos ?? InMemoryRepositories(data),
      reminderNotifier: notifier,
      child: MaterialApp(
        theme: buildTorqueTheme(),
        home: AppGate(
          shell: ReminderRouting(
            builder: (context, navigation) => AppShell(
              navigation: navigation,
              pages: {
                ShellTab.garage: GarageScreen(now: () => data.today),
                ShellTab.schedule: const ScheduleScreen(),
                ShellTab.profile: const ProfileScreen(),
              },
            ),
          ),
        ),
      ),
    ));
    for (var i = 0; i < 60; i++) {
      await t.pump(const Duration(milliseconds: 10));
    }
  }

  Future<void> goProfile(WidgetTester t) async {
    await t.tap(find.text('Profile').last);
    await t.pumpAndSettle();
  }

  testWidgets('Profile shows quiet hours, and saves a window and clears it', (t) async {
    await open(t);
    await goProfile(t);
    final user = BlocProvider.of<UserCubit>(t.element(find.byType(ProfileScreen)));
    expect(find.text('Quiet hours'), findsOneWidget);
    expect(find.text('Off'), findsOneWidget);
    expect(find.textContaining('blocked'), findsNothing);

    await t.tap(find.text('Quiet hours'));
    await t.pumpAndSettle();
    await t.tap(find.byType(Switch).last);
    await t.pumpAndSettle();
    expect(find.text('22:00'), findsOneWidget); // sensible defaults
    expect(find.text('07:00'), findsOneWidget);
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();

    expect(user.state.reminders.quietHoursStartMinute, 22 * 60);
    expect(user.state.reminders.quietHoursEndMinute, 7 * 60);
    expect(find.text('22:00 – 07:00'), findsOneWidget);
    expect(user.state.reminders.leadDistanceMiles, 1000); // other settings untouched

    await t.tap(find.text('22:00 – 07:00'));
    await t.pumpAndSettle();
    await t.tap(find.byType(Switch).last);
    await t.pumpAndSettle();
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    expect(user.state.reminders.quietHoursStartMinute, isNull);
    expect(user.state.reminders.quietHoursEndMinute, isNull);
    expect(find.text('Off'), findsOneWidget);
  });

  testWidgets('a denied system permission shows a hint, only while push is on', (t) async {
    await open(t, n: FakeReminderNotifier(granted: false, grantOnRequest: false));
    await goProfile(t);
    expect(find.textContaining('Notifications are blocked'), findsOneWidget);

    final user = BlocProvider.of<UserCubit>(t.element(find.byType(ProfileScreen)));
    await user.updateReminders(user.state.reminders.copyWith(pushEnabled: false));
    await t.pumpAndSettle();
    expect(find.textContaining('Notifications are blocked'), findsNothing);
  });

  testWidgets('the app asks the system for permission after the first vehicle is in', (t) async {
    await open(t, n: FakeReminderNotifier(granted: false, grantOnRequest: true));
    expect(notifier.requests, 1);
    await goProfile(t);
    expect(find.textContaining('Notifications are blocked'), findsNothing);
  });

  testWidgets('tapping a reminder opens the Schedule for that vehicle and closes what is on top', (t) async {
    await open(t);
    final garage = BlocProvider.of<GarageCubit>(t.element(find.byType(GarageScreen)));
    expect(garage.state.selected!.id, 'v-mx5');

    // Something is open on top, as if the user were mid-task.
    showLogService(t.element(find.byType(GarageScreen)));
    await t.pumpAndSettle();
    expect(find.text('Select what was done'), findsOneWidget);

    notifier.tap('v-ioniq5|v-ioniq5:cabin-filter');
    await t.pumpAndSettle();

    expect(find.text('Select what was done'), findsNothing);
    expect(garage.state.selected!.id, 'v-ioniq5');
    expect(find.text('Schedule'), findsWidgets);
    expect(find.text('2023 Hyundai Ioniq 5'), findsOneWidget); // Schedule header for the Ioniq
  });

  testWidgets('launching from a notification lands on the Schedule', (t) async {
    final n = FakeReminderNotifier()..launch = 'v-mx5|v-mx5:engine-oil';
    await open(t, n: n);
    await t.pumpAndSettle();
    expect(find.text('Log as done'), findsOneWidget); // the overdue card on the Schedule tab
  });

  testWidgets('Welcome on first run does not plan or prompt', (t) async {
    await open(t, repos: InMemoryRepositories.empty());
    expect(find.text('Add your first vehicle'), findsOneWidget);
    expect(notifier.requests, 0);
    expect(notifier.delivered, isEmpty);
    expect(BlocProvider.of<ReminderCubit>(t.element(find.byType(AppGate))).state.permission, ReminderPermission.granted);
  });
}
