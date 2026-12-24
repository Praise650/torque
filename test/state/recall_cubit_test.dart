import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:torque/data/repositories/repositories.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/state/recall_cubit.dart';
import 'package:torque/state/user_cubit.dart';
import 'package:torque/ui/reminder_copy.dart';

import '../data/test_db.dart';
import '../fakes/fake_recall_lookup.dart';
import '../fakes/fake_reminder_notifier.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final data = SampleData();
  final car = data.vehicles.first;
  Recall recall(String id, {bool parkIt = false}) =>
      Recall(campaignId: id, vehicleId: car.id, summary: 'summary $id', component: 'BRAKES', parkIt: parkIt);

  late ({dynamic db, Repositories repos}) env;
  late FakeRecallLookup lookup;
  late FakeReminderNotifier notifier;
  late DateTime now;
  late UserCubit user;
  final cubits = <RecallCubit>[];

  Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 80));

  Future<RecallCubit> start() async {
    final cubit = RecallCubit(
      lookup: lookup,
      recalls: env.repos.recalls,
      vehicles: env.repos.vehicles,
      user: user,
      notifier: notifier,
      copy: recallCopy,
      now: () => now,
    );
    cubits.add(cubit);
    await settle();
    return cubit;
  }

  Future<List<Recall>> stored() => env.repos.recalls.watch(car.id).first;

  setUp(() async {
    env = openTestRepos();
    await env.repos.users.save(data.user);
    await env.repos.vehicles.upsert(car);
    lookup = FakeRecallLookup([recall('a')]);
    notifier = FakeReminderNotifier();
    now = DateTime(2026, 10, 8, 12);
    user = UserCubit(env.repos.users);
  });

  tearDown(() async {
    for (final c in cubits) {
      await c.close();
    }
    cubits.clear();
    await user.close();
    await env.db.close();
  });

  test('first check stores the campaigns without notifying', () async {
    final cubit = await start();
    expect((await stored()).single.campaignId, 'a');
    expect(cubit.state.checkedAt[car.id], now);
    expect(notifier.delivered, isEmpty);
  });

  test('checks again only once the interval has passed', () async {
    await start();
    now = now.add(const Duration(days: 6));
    await start();
    expect(lookup.asked, hasLength(1));
    now = now.add(const Duration(days: 1));
    await start();
    expect(lookup.asked, hasLength(2));
  });

  test('a campaign that appears later is notified once', () async {
    final cubit = await start();
    lookup.result = [recall('a'), recall('b', parkIt: true)];
    await cubit.checkNow(car.id);
    await cubit.checkNow(car.id);
    final n = notifier.delivered.single;
    expect(n.title, 'New recall for ${car.year} ${car.make} ${car.model}');
    expect(n.body, 'NHTSA advises not driving affected vehicles.');
    expect(n.payload, '${car.id}|recalls');
  });

  test('a notice during quiet hours is scheduled and survives a re-plan', () async {
    await env.repos.users.save(User(
      id: data.user.id,
      name: data.user.name,
      reminders: const ReminderSettings(quietHoursStartMinute: 22 * 60, quietHoursEndMinute: 7 * 60),
    ));
    await settle();
    final cubit = await start();
    now = DateTime(2026, 10, 8, 23);
    lookup.result = [recall('b')];
    await cubit.checkNow(car.id);
    expect(notifier.scheduled.single.$2, DateTime(2026, 10, 9, 7));
    await notifier.cancelPending();
    expect(notifier.scheduled, hasLength(1));
  });

  test('marked done stays done, and an empty answer removes nothing', () async {
    final cubit = await start();
    await cubit.setResolved((await stored()).single, true);
    await cubit.checkNow(car.id);
    expect((await stored()).single.isOpen, isFalse);
    lookup.result = [];
    await cubit.checkNow(car.id);
    expect((await stored()).single.campaignId, 'a');
  });

  test('a failed lookup records no check and is retried on resume', () async {
    lookup.result = null;
    final cubit = await start();
    expect(cubit.state.failed, {car.id});
    expect(cubit.state.checkedAt, isEmpty);
    expect(cubit.state.checking, isEmpty);

    lookup.result = [recall('a')];
    cubit.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await settle();
    expect(cubit.state.failed, isEmpty);
    expect(cubit.state.checkedAt[car.id], now);
  });

  test('a vehicle deleted mid-lookup is ignored', () async {
    await env.repos.vehicles.delete(car.id);
    expect(await env.repos.recalls.saveLookup(car.id, [recall('a')], at: now), isEmpty);
    expect(await env.repos.recalls.watchCheckedAt().first, isEmpty);
  });
}
