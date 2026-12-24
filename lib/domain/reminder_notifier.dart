/// What to show in a notification.
class NotificationContent {
  const NotificationContent({required this.id, required this.title, required this.body, required this.payload});

  /// Stable per reminder, so a scheduled one can be told apart and replaced.
  final int id;
  final String title;
  final String body;

  /// Handed back when the notification is tapped.
  final String payload;
}

/// The second half of a recall notification's payload ("vehicleId|recalls"),
/// where a service reminder carries the item id.
const recallPayloadItem = 'recalls';

/// Delivers local notifications. The only part of reminders that touches the
/// operating system; everything else is plain Dart.
abstract interface class ReminderNotifier {
  Future<void> initialize();

  /// Whether notifications may be shown right now.
  Future<bool> hasPermission();

  /// Asks the user for permission (a system dialog where one is available).
  /// Returns whether it is granted.
  Future<bool> requestPermission();

  /// Cancels scheduled service reminders that have not been delivered yet.
  /// Delivered ones stay in the tray, and so do recall notices waiting for
  /// quiet hours to end.
  Future<void> cancelPending();

  Future<void> deliver(NotificationContent content);
  Future<void> schedule(NotificationContent content, DateTime at);

  /// Payloads of notifications tapped while the app is running or in the
  /// background.
  Stream<String> get taps;

  /// Payload of the notification that launched the app, if one did.
  Future<String?> launchPayload();
}
