import 'dart:async';

import 'package:torque/domain/reminder_notifier.dart';

/// Records what would reach the operating system.
class FakeReminderNotifier implements ReminderNotifier {
  FakeReminderNotifier({this.granted = true, this.grantOnRequest = true});

  /// Whether notifications are currently allowed.
  bool granted;

  /// What the system dialog answers when asked.
  bool grantOnRequest;
  String? launch;

  final delivered = <NotificationContent>[];
  final scheduled = <(NotificationContent, DateTime)>[];
  int requests = 0;
  int cancels = 0;
  int failNextDeliveries = 0;
  final _taps = StreamController<String>.broadcast();

  void tap(String payload) => _taps.add(payload);

  @override
  Stream<String> get taps => _taps.stream;

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> hasPermission() async => granted;

  @override
  Future<bool> requestPermission() async {
    requests++;
    granted = grantOnRequest;
    return granted;
  }

  @override
  Future<void> cancelPending() async {
    cancels++;
    scheduled.removeWhere((s) => !s.$1.payload.endsWith('|$recallPayloadItem'));
  }

  @override
  Future<void> deliver(NotificationContent c) async {
    if (failNextDeliveries > 0) {
      failNextDeliveries--;
      throw StateError('delivery failed');
    }
    delivered.add(c);
  }

  @override
  Future<void> schedule(NotificationContent c, DateTime at) async => scheduled.add((c, at));

  @override
  Future<String?> launchPayload() async => launch;
}
