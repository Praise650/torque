import '../../domain/domain.dart';
import '../../domain/units.dart';
import '../../state/garage_cubit.dart';
import '../../state/schedule_cubit.dart';
import '../../state/user_cubit.dart';
import '../format.dart';

class VehicleChip {
  const VehicleChip(this.id, this.label, {required this.selected});

  final String id;
  final String label;
  final bool selected;
}

class StatTile {
  const StatTile(this.label, this.value);

  final String label;
  final String value;
}

class RecallBannerData {
  const RecallBannerData({required this.title, required this.summary});

  final String title;
  final String summary;
}

enum NextUpTrailing { none, overdueTag, partsOnHand }

class NextUpRow {
  const NextUpRow({
    required this.itemId,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.trailing,
  });

  final String itemId;
  final String title;
  final String subtitle;
  final ServiceStatus status;
  final NextUpTrailing trailing;
}

/// Everything the Garage screen shows, already formatted. Pure, so the
/// logic is testable without widgets.
class GarageViewModel {
  const GarageViewModel({
    required this.chips,
    required this.hasAlerts,
    required this.heroTitle,
    required this.odometer,
    required this.odometerUnit,
    required this.syncLine,
    required this.syncLive,
    required this.stats,
    required this.recall,
    required this.nextUp,
  });

  final List<VehicleChip> chips;

  /// Bell dot: an open recall or an overdue item.
  final bool hasAlerts;
  final String heroTitle;
  final String odometer;
  final String odometerUnit;
  final String syncLine;

  /// True for OBD-II / connected-car sources (sage dot), false for manual.
  final bool syncLive;
  final List<StatTile> stats;
  final RecallBannerData? recall;
  final List<NextUpRow> nextUp;

  /// Null when there is no vehicle to show.
  static GarageViewModel? from({
    required GarageState garage,
    required ScheduleState schedule,
    required UserState user,
    required DateTime now,
  }) {
    final v = garage.selected;
    if (v == null) return null;
    final units = Units(user.unitSystem);

    final recall = garage.openRecalls.isEmpty ? null : garage.openRecalls.first;
    final overdue = schedule.overdue.length;
    final dueCount = overdue + schedule.dueSoon.length;

    final avg = averageMilesPerMonth(v.odometerHistory);
    final oil = schedule.entries
        .where((e) => e.item.category == ServiceCategory.oil)
        .firstOrNull;

    // Telemetry (battery voltage, DTCs) isn't modelled until OBD-II lands, so
    // only derived stats are shown.
    final stats = [
      StatTile('Avg / mo', avg == null ? '—' : units.formatDistance(avg)),
      if (!v.isEv && oil != null)
        StatTile('Oil life', '${((1 - oil.status.progress) * 100).clamp(0, 100).round()}%'),
      StatTile('Due items', '$dueCount'),
      if (v.isEv) StatTile('Open recalls', '${garage.openRecalls.length}'),
    ];

    final source = sourceLabel(v.odometerSource);
    final sync = v.lastSync;
    final syncLine = sync == null
        ? source
        : v.odometerSource == OdometerSource.manual
            ? '$source · updated ${formatAgo(sync, now)}'
            : '$source · synced ${formatAgo(sync, now)}';

    return GarageViewModel(
      chips: [
        for (final x in garage.vehicles)
          VehicleChip(x.id, x.model, selected: x.id == v.id),
      ],
      hasAlerts: recall != null || overdue > 0,
      heroTitle: [v.displayName, if (v.trim != null) v.trim].join(' · '),
      odometer: Units.groupDigits(units.distance(v.odometerMiles)),
      odometerUnit: units.distanceUnit,
      syncLine: syncLine,
      syncLive: v.odometerSource != OdometerSource.manual,
      stats: stats,
      recall: recall == null
          ? null
          : RecallBannerData(
              // Matched by model, not VIN, so it may not apply to this car.
              title: recall.parkIt
                  ? 'Do-not-drive recall · NHTSA ${recall.shortId}'
                  : 'Model recall · NHTSA ${recall.shortId}',
              summary: recall.summary,
            ),
      nextUp: [
        for (final e in schedule.nextUp())
          NextUpRow(
            itemId: e.item.id,
            title: [e.item.name, if (e.item.spec != null) e.item.spec].join(' · '),
            subtitle: dueLine(e.status, units),
            status: e.status.status,
            trailing: e.status.status == ServiceStatus.overdue
                ? NextUpTrailing.overdueTag
                : e.parts.onHand
                    ? NextUpTrailing.partsOnHand
                    : NextUpTrailing.none,
          ),
      ],
    );
  }
}
