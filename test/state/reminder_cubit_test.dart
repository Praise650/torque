import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/state/reminder_cubit.dart';
import 'package:torque/state/user_cubit.dart';
import 'package:torque/ui/reminder_copy.dart';

import '../fakes/fake_reminder_notifier.dart';
import '../fakes/in_memory_repositories.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final data = SampleData();
  late InMemoryRepositories repos;
  late FakeReminderNotifier notifier;
  late UserCubit user;
  late DateTime clock;
  final cubits = <ReminderCubit>[];

  ReminderCubit make({FakeReminderNotifier? n, InMemoryRepositories? r}) {
    final c = ReminderCubit(
      notifier: n ?? notifier,
      log: (r ?? repos).reminderLog,
      services: (r ?? repos).services,
      vehicles: (r ?? repos).vehicles,
      parts: (r ?? repos).parts,
      user: user,
      copy: reminderCopy,
      now: () => clock,
    );
    cubits.add(c);
    return c;
  }

  /// Lets the stream chain and the plan (several awaits) run to completion.
  Future<void> settle() async {
    for (var i = 0; i < 30; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  setUp(() async {
    repos = InMemoryRepositories(data);
    notifier = FakeReminderNotifier();
    user = UserCubit(repos.users);
    clock = data.today;
    await settle();
  });

  tearDown(() async {
    for (final c in cubits) {
      await c.close();
    }
    cubits.clear();
    await user.close();
  });

  test('delivers what is already overdue, with exact copy', () async {
    make();
    await settle();

    final oil = notifier.delivered.singleWhere((n) => n.title.startsWith('Engine oil'));
    expect(oil.title, 'Engine oil & filter is overdue');
    expect(oil.body, 'MX-5 RF · Overdue 41 days. 1 part short.');
    expect(oil.payload, 'v-mx5|v-mx5:engine-oil');
  });

  test('schedules the rest for later and counts them', () async {
    final c = make();
    await settle();

    expect(notifier.scheduled, isNotEmpty);
    expect(notifier.scheduled.every((s) => s.$2.isAfter(clock)), isTrue);
    expect(c.state.scheduled, notifier.scheduled.length);
    expect(c.state.permission, ReminderPermission.granted);
  });

  test('does not repeat itself on a re-plan or after a restart', () async {
    final c = make();
    await settle();
    final first = notifier.delivered.length;
    expect(first, greaterThan(0));

    await c.refresh();
    await settle();
    expect(notifier.delivered.length, first);

    // A new process: new cubit, same database.
    await c.close();
    make();
    await settle();
    expect(notifier.delivered.length, first);
  });

  test('logging a service removes its reminders and starts a new round', () async {
    make();
    await settle();
    final cancelsBefore = notifier.cancels;
    final deliveredBefore = notifier.delivered.length;

    await repos.services.logService(ServiceLogEntry(
      id: 'l1',
      vehicleId: 'v-mx5',
      date: clock,
      mileage: 41200,
      serviceItemIds: const ['v-mx5:engine-oil'],
    ));
    await settle();

    expect(notifier.cancels, greaterThan(cancelsBefore)); // the old plan was torn down
    expect(notifier.delivered.length, deliveredBefore); // nothing new is due
    expect(notifier.scheduled.any((s) => s.$1.payload == 'v-mx5|v-mx5:engine-oil'), isTrue); // next round projected
  });

  test('a failed delivery is retried, not recorded as sent', () async {
    notifier.failNextDeliveries = 1;
    final c = make();
    await settle();
    final afterFirst = notifier.delivered.length;

    await c.refresh();
    await settle();
    expect(notifier.delivered.length, afterFirst + 1);
  });

  group('permission', () {
    test('denied: nothing is sent, and the system is asked only once per run', () async {
      notifier = FakeReminderNotifier(granted: false, grantOnRequest: false);
      final c = make();
      await settle();
      expect(notifier.requests, 1);
      expect(c.state.permission, ReminderPermission.denied);
      expect(notifier.delivered, isEmpty);
      expect(notifier.scheduled, isEmpty);

      await c.refresh();
      await settle();
      expect(notifier.requests, 1);
    });

    test('granted later in system settings: the next plan sends what was waiting', () async {
      notifier = FakeReminderNotifier(granted: false, grantOnRequest: false);
      final c = make();
      await settle();
      expect(notifier.delivered, isEmpty);

      notifier.granted = true;
      await c.refresh();
      await settle();
      expect(notifier.delivered, isNotEmpty);
      expect(c.state.permission, ReminderPermission.granted);
    });

    test('an empty garage is not asked for permission', () async {
      final empty = InMemoryRepositories.empty();
      await empty.users.save(data.user);
      user = UserCubit(empty.users);
      await settle();
      make(r: empty);
      await settle();
      expect(notifier.requests, 0);
    });
  });

  group('settings', () {
    test('push off: nothing sent, pending cancelled, no permission request', () async {
      await repos.users.save(data.user.copyWith(reminders: const ReminderSettings(pushEnabled: false)));
      await settle();
      make();
      await settle();
      expect(notifier.delivered, isEmpty);
      expect(notifier.scheduled, isEmpty);
      expect(notifier.requests, 0);
      expect(notifier.cancels, greaterThan(0));
    });

    test('turning push off removes what was scheduled; turning it on restores it', () async {
      make();
      await settle();
      expect(notifier.scheduled, isNotEmpty);

      await repos.users.save(data.user.copyWith(reminders: const ReminderSettings(pushEnabled: false)));
      await settle();
      expect(notifier.scheduled, isEmpty);

      await repos.users.save(data.user);
      await settle();
      expect(notifier.scheduled, isNotEmpty);
    });

    test('quiet hours hold an immediate reminder until they end', () async {
      final minutes = clock.hour * 60 + clock.minute;
      await repos.users.save(data.user.copyWith(
        reminders: ReminderSettings(
          quietHoursStartMinute: (minutes - 30) % (24 * 60),
          quietHoursEndMinute: (minutes + 60) % (24 * 60),
        ),
      ));
      await settle();
      make();
      await settle();

      expect(notifier.delivered, isEmpty);
      final overdue = notifier.scheduled.where((s) => s.$1.title.contains('overdue')).map((s) => s.$2);
      expect(overdue.any((at) => at == DateTime(clock.year, clock.month, clock.day, clock.hour, clock.minute).add(const Duration(minutes: 60))), isTrue);
    });

    test('metric users get distances in their units', () async {
      await repos.users.save(data.user.copyWith(unitSystem: UnitSystem.metric));
      await settle();
      make();
      await settle();
      expect(notifier.scheduled.map((s) => s.$1.title).join(' '), contains('km'));
    });
  });

  test('never schedules more than the platform allows', () async {
    for (var i = 0; i < 40; i++) {
      await repos.services.upsertItem(ServiceItem(
        id: 'extra-$i',
        vehicleId: 'v-mx5',
        name: 'Extra $i',
        timeInterval: const Duration(days: 400),
        lastDoneMileage: 41200,
        lastDoneDate: clock,
      ));
    }
    final c = make();
    await settle();
    expect(notifier.scheduled.length, maxScheduledReminders);
    expect(c.state.scheduled, maxScheduledReminders);
  });

  group('taps', () {
    test('a tap while running reaches the stream, and the launch tap is available', () async {
      notifier.launch = 'v-mx5|v-mx5:engine-oil';
      final c = make();
      await settle();

      final taps = <ReminderTap>[];
      c.taps.listen(taps.add);
      notifier.tap('v-ioniq5|v-ioniq5:cabin-filter');
      await settle();
      expect(taps.single.vehicleId, 'v-ioniq5');
      expect(taps.single.itemId, 'v-ioniq5:cabin-filter');

      expect((await c.launchTap)!.itemId, 'v-mx5:engine-oil');
    });

    test('malformed payloads are ignored', () async {
      final c = make();
      await settle();
      final taps = <ReminderTap>[];
      c.taps.listen(taps.add);
      notifier.tap('garbage');
      await settle();
      expect(taps, isEmpty);
    });
  });

  test('no launch tap when the app was opened normally', () async {
    final c = make();
    await settle();
    expect(await c.launchTap, isNull);
  });

  test('app resume re-plans', () async {
    make();
    await settle();
    final cancels = notifier.cancels;
    WidgetsBinding.instance.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settle();
    expect(notifier.cancels, greaterThan(cancels));
  });

  test('notificationId is stable, positive, 31-bit and spreads keys', () {
    expect(notificationId('a|overdue|1|2'), notificationId('a|overdue|1|2'));
    expect(notificationId('a|overdue|1|2'), isNot(notificationId('a|dueSoon|1|2')));
    for (final k in ['', 'x', 'v-mx5:engine-oil|overdue|1760000000000|35800']) {
      expect(notificationId(k), inInclusiveRange(0, 0x7fffffff));
    }
    expect(notificationId(''), 0x811c9dc5 & 0x7fffffff); // FNV-1a of the empty string is its offset basis
  });
}
