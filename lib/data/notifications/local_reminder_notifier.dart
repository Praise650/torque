import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../domain/reminder_notifier.dart';

/// [ReminderNotifier] over flutter_local_notifications (Android and iOS).
/// On other platforms it does nothing and reports no permission.
class LocalReminderNotifier implements ReminderNotifier {
  LocalReminderNotifier([FlutterLocalNotificationsPlugin? plugin])
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  final _taps = StreamController<String>.broadcast();
  bool _ready = false;

  static bool get _supported =>
      !kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'service_reminders',
      'Service reminders',
      channelDescription: 'Maintenance due soon or overdue, and new recalls',
      importance: Importance.high,
      priority: Priority.high,
    ),
    iOS: DarwinNotificationDetails(),
  );

  @override
  Stream<String> get taps => _taps.stream;

  @override
  Future<void> initialize() async {
    if (_ready || !_supported) return;
    tz_data.initializeTimeZones();
    try {
      tz.setLocalLocation(tz.getLocation((await FlutterTimezone.getLocalTimezone()).identifier));
    } catch (_) {
      // Stays UTC. Scheduled instants are still correct; only the zone name differs.
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        // Permission is requested explicitly, at a moment we choose.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (r) {
        final payload = r.payload;
        if (payload != null) _taps.add(payload);
      },
    );
    _ready = true;
  }

  @override
  Future<bool> hasPermission() async {
    if (!_ready) return false;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android =>
        await _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.areNotificationsEnabled() ?? false,
      TargetPlatform.iOS =>
        (await _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()?.checkPermissions())?.isEnabled ?? false,
      _ => false,
    };
  }

  @override
  Future<bool> requestPermission() async {
    if (!_ready) return false;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android =>
        await _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission() ?? false,
      TargetPlatform.iOS =>
        await _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()?.requestPermissions(alert: true, sound: true) ?? false,
      _ => false,
    };
  }

  @override
  Future<void> cancelPending() async {
    if (!_ready) return;
    for (final p in await _plugin.pendingNotificationRequests()) {
      if (p.payload?.endsWith('|$recallPayloadItem') ?? false) continue;
      await _plugin.cancel(id: p.id);
    }
  }

  @override
  Future<void> deliver(NotificationContent c) async {
    if (!_ready) return;
    await _plugin.show(id: c.id, title: c.title, body: c.body, notificationDetails: _details, payload: c.payload);
  }

  @override
  Future<void> schedule(NotificationContent c, DateTime at) async {
    if (!_ready) return;
    await _plugin.zonedSchedule(
      id: c.id,
      title: c.title,
      body: c.body,
      scheduledDate: tz.TZDateTime.from(at, tz.local),
      notificationDetails: _details,
      // Inexact: delivery may slip by minutes, and no exact-alarm permission is needed.
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      payload: c.payload,
    );
  }

  @override
  Future<String?> launchPayload() async {
    if (!_ready) return null;
    final d = await _plugin.getNotificationAppLaunchDetails();
    return d?.didNotificationLaunchApp == true ? d!.notificationResponse?.payload : null;
  }
}
