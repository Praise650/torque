import '../../domain/domain.dart';
import '../../domain/units.dart';
import '../../state/garage_cubit.dart';
import '../../state/user_cubit.dart';
import '../format.dart';

class ProfileVehicleRow {
  const ProfileVehicleRow({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.tag,
  });

  final String id;
  final String title;

  /// "41,200 mi · OBD-II".
  final String subtitle;

  /// "Gas" / "Hybrid" / "EV".
  final String tag;
}

/// Everything the Profile screen shows, already formatted.
class ProfileViewModel {
  const ProfileViewModel({
    required this.initials,
    required this.name,
    required this.contactLine,
    required this.vehicles,
    required this.pushEnabled,
    required this.leadLabel,
    required this.quietHoursLabel,
    required this.notificationsBlocked,
    required this.recallLabel,
    required this.unitSystem,
  });

  final String initials;
  final String name;

  /// "email · city"; empty when neither is set.
  final String contactLine;
  final List<ProfileVehicleRow> vehicles;
  final bool pushEnabled;

  /// "1,000 mi / 30 days".
  final String leadLabel;

  /// "Off" or "22:00 – 07:00".
  final String quietHoursLabel;

  /// Push is on in the app but the system won't show notifications.
  final bool notificationsBlocked;

  /// "Weekly, by VIN".
  final String recallLabel;
  final UnitSystem unitSystem;

  /// Null until a user exists.
  static ProfileViewModel? from({
    required UserState user,
    required GarageState garage,
    bool notificationsDenied = false,
  }) {
    final u = user.user;
    if (u == null) return null;
    final units = Units(u.unitSystem);
    final r = u.reminders;
    final recallDays = r.recallCheckInterval.inDays;

    return ProfileViewModel(
      initials: u.initials,
      name: u.name,
      contactLine: [
        if (u.email != null && u.email!.isNotEmpty) u.email,
        if (u.city != null && u.city!.isNotEmpty) u.city,
      ].join(' · '),
      vehicles: [
        for (final v in garage.vehicles)
          ProfileVehicleRow(
            id: v.id,
            title: v.displayName,
            subtitle:
                '${units.formatDistance(v.odometerMiles)} · ${sourceLabel(v.odometerSource)}',
            tag: switch (v.powertrain) {
              Powertrain.gas => 'Gas',
              Powertrain.hybrid => 'Hybrid',
              Powertrain.ev => 'EV',
            },
          ),
      ],
      pushEnabled: r.pushEnabled,
      leadLabel:
          '${units.formatDistance(r.leadDistanceMiles)} / ${r.leadTime.inDays} days',
      quietHoursLabel: formatQuietHours(
        r.quietHoursStartMinute,
        r.quietHoursEndMinute,
      ),
      notificationsBlocked: r.pushEnabled && notificationsDenied,
      recallLabel: recallDays == 7
          ? 'Weekly, by model'
          : 'Every $recallDays days, by model',
      unitSystem: u.unitSystem,
    );
  }
}

/// "07:00" from minutes since midnight.
String formatClock(int minutes) =>
    '${(minutes ~/ 60).toString().padLeft(2, '0')}:${(minutes % 60).toString().padLeft(2, '0')}';

/// "22:00 – 07:00", or "Off" when no window is set.
String formatQuietHours(int? startMinute, int? endMinute) =>
    startMinute == null || endMinute == null || startMinute == endMinute
    ? 'Off'
    : '${formatClock(startMinute)} – ${formatClock(endMinute)}';
