import 'dart:async';
import 'dart:developer' as developer;

import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';

import '../domain/domain.dart';
import '../domain/recall_lookup.dart';
import '../domain/reminder_notifier.dart';
import '../domain/repositories.dart';
import 'reminder_cubit.dart' show notificationId;
import 'user_cubit.dart';

class RecallState extends Equatable {
  const RecallState({
    this.checkedAt = const {},
    this.checking = const {},
    this.failed = const {},
  });

  /// Last successful lookup, by vehicle id.
  final Map<String, DateTime> checkedAt;

  /// Vehicles being looked up now.
  final Set<String> checking;

  /// Vehicles whose latest lookup could not be done.
  final Set<String> failed;

  RecallState copyWith({
    Map<String, DateTime>? checkedAt,
    Set<String>? checking,
    Set<String>? failed,
  }) => RecallState(
    checkedAt: checkedAt ?? this.checkedAt,
    checking: checking ?? this.checking,
    failed: failed ?? this.failed,
  );

  @override
  List<Object?> get props => [checkedAt, checking, failed];
}

typedef RecallCopy =
    ({String title, String body}) Function(Vehicle vehicle, List<Recall> found);

/// Looks up each vehicle's recalls when the last check is older than the user's
/// interval: at launch, when a vehicle is added and when the app comes back to
/// the foreground. There is no check while the app is closed.
class RecallCubit extends Cubit<RecallState> with WidgetsBindingObserver {
  RecallCubit({
    required RecallLookup lookup,
    required RecallRepository recalls,
    required VehicleRepository vehicles,
    required UserCubit user,
    required ReminderNotifier notifier,
    required RecallCopy copy,
    DateTime Function() now = DateTime.now,
  }) : _lookup = lookup,
       _recalls = recalls,
       _user = user,
       _notifier = notifier,
       _copy = copy,
       _now = now,
       super(const RecallState()) {
    WidgetsBinding.instance.addObserver(this);
    _checkedSub = recalls.watchCheckedAt().listen(
      (m) => emit(state.copyWith(checkedAt: m)),
    );
    _dataSub = Rx.combineLatest2(
      vehicles.watchAll(),
      user.stream.startWith(user.state).where((s) => s.loaded),
      (vs, _) => vs,
    ).listen((vs) {
      _vehicles = vs;
      _checkStale();
    });
  }

  final RecallLookup _lookup;
  final RecallRepository _recalls;
  final UserCubit _user;
  final ReminderNotifier _notifier;
  final RecallCopy _copy;
  final DateTime Function() _now;

  late final StreamSubscription<Map<String, DateTime>> _checkedSub;
  late final StreamSubscription<List<Vehicle>> _dataSub;
  List<Vehicle> _vehicles = const [];

  /// Vehicles already tried since the app last came to the foreground, so a
  /// failing lookup is not repeated on every data change.
  final _attempted = <String>{};

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    _attempted.clear();
    _checkStale();
  }

  Future<void> _checkStale() async {
    try {
      final checked = await _recalls.watchCheckedAt().first;
      final interval = _user.state.reminders.recallCheckInterval;
      for (final v in _vehicles) {
        final last = checked[v.id];
        if (last != null && _now().difference(last) < interval) continue;
        if (_attempted.add(v.id)) unawaited(_check(v));
      }
    } catch (e, st) {
      _log(e, st);
    }
  }

  /// The vehicle's stored recalls, open first.
  Stream<List<Recall>> watch(String vehicleId) => _recalls.watch(vehicleId);

  /// Looks the vehicle up now, however recent the last check.
  Future<void> checkNow(String vehicleId) async {
    final v = _vehicles.where((v) => v.id == vehicleId).firstOrNull;
    if (v != null) await _check(v);
  }

  Future<void> setResolved(Recall recall, bool resolved) => _recalls.setStatus(
    recall.vehicleId,
    recall.campaignId,
    resolved ? RecallStatus.resolved : RecallStatus.open,
  );

  Future<void> _check(Vehicle v) async {
    if (isClosed || state.checking.contains(v.id)) return;
    emit(
      state.copyWith(
        checking: {...state.checking, v.id},
        failed: {...state.failed}..remove(v.id),
      ),
    );
    var ok = false;
    try {
      final found = await _lookup.lookup(v);
      if (found != null && !isClosed) {
        final before = (await _recalls.watchCheckedAt().first)[v.id];
        final fresh = await _recalls.saveLookup(v.id, found, at: _now());
        ok = true;
        // The first lookup lists years of campaigns; the Garage banner covers
        // those. Only later arrivals are news.
        if (before != null && fresh.isNotEmpty) await _notify(v, fresh);
      }
    } catch (e, st) {
      _log(e, st);
    }
    if (isClosed) return;
    emit(
      state.copyWith(
        checking: {...state.checking}..remove(v.id),
        failed: ok ? null : {...state.failed, v.id},
      ),
    );
  }

  Future<void> _notify(Vehicle v, List<Recall> fresh) async {
    final settings = _user.state.reminders;
    if (!settings.pushEnabled) return;
    await _notifier.initialize();
    if (!await _notifier.hasPermission()) return;

    final text = _copy(v, fresh);
    final content = NotificationContent(
      id: notificationId('recall|${v.id}|${fresh.first.campaignId}'),
      title: text.title,
      body: text.body,
      payload: '${v.id}|$recallPayloadItem',
    );
    final now = _now();
    final at = applyQuietHours(
      now,
      startMinute: settings.quietHoursStartMinute,
      endMinute: settings.quietHoursEndMinute,
    );
    at.isAfter(now)
        ? await _notifier.schedule(content, at)
        : await _notifier.deliver(content);
  }

  void _log(Object e, StackTrace st) => developer.log(
    'Recall check failed',
    name: 'torque.recalls',
    error: e,
    stackTrace: st,
  );

  @override
  Future<void> close() {
    WidgetsBinding.instance.removeObserver(this);
    _checkedSub.cancel();
    _dataSub.cancel();
    return super.close();
  }
}
