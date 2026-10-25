import 'dart:async';
import 'dart:developer' as developer;

import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';

import '../domain/domain.dart';
import '../domain/reminder_notifier.dart';
import '../domain/repositories.dart';
import '../domain/units.dart';
import 'user_cubit.dart';

enum ReminderPermission { unknown, granted, denied }

class ReminderState extends Equatable {
  const ReminderState({this.permission = ReminderPermission.unknown, this.scheduled = 0});

  final ReminderPermission permission;

  /// Reminders waiting for their time after the last plan.
  final int scheduled;

  @override
  List<Object?> get props => [permission, scheduled];
}

/// A tapped notification: which vehicle and item it was about.
class ReminderTap {
  const ReminderTap(this.vehicleId, this.itemId);

  final String vehicleId;
  final String itemId;
}

typedef ReminderCopy = ({String title, String body}) Function(
  PlannedReminder reminder, {
  required Units units,
  required ReminderSettings settings,
});

/// iOS keeps at most 64 pending notifications; the rest are planned later as
/// their time approaches.
const maxScheduledReminders = 60;

/// Keeps scheduled notifications in step with the app's data: re-plans when
/// items, vehicles, parts or reminder settings change and when the app comes
/// back to the foreground.
class ReminderCubit extends Cubit<ReminderState> with WidgetsBindingObserver {
  ReminderCubit({
    required ReminderNotifier notifier,
    required ReminderLogRepository log,
    required ServiceRepository services,
    required VehicleRepository vehicles,
    required PartsRepository parts,
    required UserCubit user,
    required ReminderCopy copy,
    DateTime Function() now = DateTime.now,
  })  : _notifier = notifier,
        _log = log,
        _user = user,
        _copy = copy,
        _now = now,
        super(const ReminderState()) {
    WidgetsBinding.instance.addObserver(this);
    _start(services, vehicles, parts);
  }

  final ReminderNotifier _notifier;
  final ReminderLogRepository _log;
  final UserCubit _user;
  final ReminderCopy _copy;
  final DateTime Function() _now;

  final _taps = StreamController<ReminderTap>.broadcast();
  StreamSubscription<Object?>? _dataSub;
  StreamSubscription<String>? _tapSub;

  ({List<ServiceItem> items, List<Vehicle> vehicles, List<Part> shelf})? _data;
  bool _running = false;
  bool _dirty = false;
  bool _askedThisRun = false;
  bool _wasEnabled = false;
  final _launchTap = Completer<ReminderTap?>();

  /// Taps on notifications while the app is running.
  Stream<ReminderTap> get taps => _taps.stream;

  /// The tap that launched the app; completes with null if it was not
  /// launched from a notification. Completes once notifications are set up.
  Future<ReminderTap?> get launchTap => _launchTap.future;

  Future<void> _start(ServiceRepository services, VehicleRepository vehicles, PartsRepository parts) async {
    try {
      await _notifier.initialize();
      _launchTap.complete(_parse(await _notifier.launchPayload()));
      _tapSub = _notifier.taps.listen((p) {
        final tap = _parse(p);
        if (tap != null) _taps.add(tap);
      });
    } catch (e, st) {
      // Without notification support the app still works; reminders are off.
      developer.log('Reminders unavailable', name: 'torque.reminders', error: e, stackTrace: st);
      if (!_launchTap.isCompleted) _launchTap.complete(null);
    }
    if (isClosed) return;
    _dataSub = Rx.combineLatest4<List<ServiceItem>, List<Vehicle>, List<Part>, ReminderSettings, Object>(
      services.watchAllItems(),
      vehicles.watchAll(),
      parts.watchAll(),
      _user.stream.startWith(_user.state).where((s) => s.loaded).map((s) => s.reminders).distinct(_sameSettings),
      (items, vs, shelf, _) => _data = (items: items, vehicles: vs, shelf: shelf),
    ).listen((_) => _replanSoon());
  }

  static bool _sameSettings(ReminderSettings a, ReminderSettings b) =>
      a.pushEnabled == b.pushEnabled &&
      a.leadDistanceMiles == b.leadDistanceMiles &&
      a.leadTime == b.leadTime &&
      a.quietHoursStartMinute == b.quietHoursStartMinute &&
      a.quietHoursEndMinute == b.quietHoursEndMinute;

  static ReminderTap? _parse(String? payload) {
    final parts = payload?.split('|');
    return parts != null && parts.length == 2 ? ReminderTap(parts[0], parts[1]) : null;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _replanSoon();
  }

  /// Plans again after the user's answer to the system permission dialog or a
  /// change made in system settings.
  Future<void> refresh() => _replanSoon();

  /// Re-plans now, or right after the plan in progress. Calls made meanwhile
  /// collapse into one more run.
  Future<void> _replanSoon() async {
    if (_running) {
      _dirty = true;
      return;
    }
    _running = true;
    try {
      do {
        _dirty = false;
        await _replan();
      } while (_dirty && !isClosed);
    } catch (e, st) {
      // A failed plan is retried at the next change; never crash the app.
      developer.log('Reminder plan failed', name: 'torque.reminders', error: e, stackTrace: st);
    } finally {
      _running = false;
    }
  }

  Future<void> _replan() async {
    final data = _data;
    final userState = _user.state;
    if (data == null || !userState.loaded || isClosed) return;
    final settings = userState.reminders;
    final now = _now();

    // Asking again after switching notifications off and on is allowed.
    if (settings.pushEnabled && !_wasEnabled) _askedThisRun = false;
    _wasEnabled = settings.pushEnabled;

    var granted = await _notifier.hasPermission();
    if (!granted && settings.pushEnabled && !_askedThisRun && data.items.isNotEmpty) {
      // Asked once there is something to be reminded about, not on first launch.
      _askedThisRun = true;
      granted = await _notifier.requestPermission();
    }
    final permission = granted ? ReminderPermission.granted : (_askedThisRun ? ReminderPermission.denied : ReminderPermission.unknown);

    // The plan is rebuilt from scratch: nothing scheduled earlier survives.
    await _notifier.cancelPending();
    if (!settings.pushEnabled || !granted) {
      await _log.replacePending(const {}, now: now);
      if (!isClosed) emit(ReminderState(permission: permission));
      return;
    }

    final planned = planReminders(
      items: data.items,
      vehiclesById: {for (final v in data.vehicles) v.id: v},
      shelf: data.shelf,
      settings: settings,
      now: now,
      alreadySent: await _log.sentKeys(now),
    );
    final units = Units(userState.unitSystem);

    final recorded = <String, DateTime>{};
    var scheduled = 0;
    for (final r in planned) {
      final text = _copy(r, units: units, settings: settings);
      final content = NotificationContent(
        id: notificationId(r.key),
        title: text.title,
        body: text.body,
        payload: '${r.vehicle.id}|${r.item.id}',
      );
      try {
        if (r.when.isAfter(now)) {
          if (scheduled >= maxScheduledReminders) continue;
          await _notifier.schedule(content, r.when);
          recorded[r.key] = r.when;
          scheduled++;
        } else {
          await _notifier.deliver(content);
          recorded[r.key] = now;
        }
      } catch (_) {
        // Not recorded, so it is tried again at the next plan.
      }
    }
    await _log.replacePending(recorded, now: now);
    if (!isClosed) emit(ReminderState(permission: permission, scheduled: scheduled));
  }

  @override
  Future<void> close() {
    WidgetsBinding.instance.removeObserver(this);
    _dataSub?.cancel();
    _tapSub?.cancel();
    _taps.close();
    return super.close();
  }
}

/// Stable positive 31-bit id for a reminder key (FNV-1a). `String.hashCode`
/// differs between runs, so it can't identify a scheduled notification.
int notificationId(String key) {
  var h = 0x811c9dc5;
  for (final c in key.codeUnits) {
    h = ((h ^ c) * 0x01000193) & 0xffffffff;
  }
  return h & 0x7fffffff;
}
