import 'enums.dart';

/// Lead time before an item counts as "due soon". Default 1,000 mi / 30 days.
class ReminderSettings {
  const ReminderSettings({
    this.pushEnabled = true,
    this.leadDistanceMiles = 1000,
    this.leadTime = const Duration(days: 30),
    this.quietHoursStartMinute,
    this.quietHoursEndMinute,
    this.recallCheckInterval = const Duration(days: 7),
  });

  final bool pushEnabled;
  final int leadDistanceMiles;
  final Duration leadTime;

  /// Minutes since local midnight; null = no quiet hours.
  final int? quietHoursStartMinute;
  final int? quietHoursEndMinute;
  final Duration recallCheckInterval;

  ReminderSettings copyWith({
    bool? pushEnabled,
    int? leadDistanceMiles,
    Duration? leadTime,
    int? quietHoursStartMinute,
    int? quietHoursEndMinute,
    Duration? recallCheckInterval,
    bool clearQuietHours = false,
  }) =>
      ReminderSettings(
        pushEnabled: pushEnabled ?? this.pushEnabled,
        leadDistanceMiles: leadDistanceMiles ?? this.leadDistanceMiles,
        leadTime: leadTime ?? this.leadTime,
        quietHoursStartMinute: clearQuietHours ? null : quietHoursStartMinute ?? this.quietHoursStartMinute,
        quietHoursEndMinute: clearQuietHours ? null : quietHoursEndMinute ?? this.quietHoursEndMinute,
        recallCheckInterval: recallCheckInterval ?? this.recallCheckInterval,
      );
}

class User {
  const User({
    required this.id,
    required this.name,
    this.email,
    this.city,
    this.unitSystem = UnitSystem.imperial,
    this.reminders = const ReminderSettings(),
  });

  final String id;
  final String name;
  final String? email;
  final String? city;
  final UnitSystem unitSystem;
  final ReminderSettings reminders;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  User copyWith({
    String? name,
    String? email,
    String? city,
    UnitSystem? unitSystem,
    ReminderSettings? reminders,
  }) =>
      User(
        id: id,
        name: name ?? this.name,
        email: email ?? this.email,
        city: city ?? this.city,
        unitSystem: unitSystem ?? this.unitSystem,
        reminders: reminders ?? this.reminders,
      );
}
