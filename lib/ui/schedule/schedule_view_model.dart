import '../../domain/domain.dart';
import '../../domain/units.dart';
import '../../state/garage_cubit.dart';
import '../../state/schedule_cubit.dart';
import '../../state/user_cubit.dart';
import '../format.dart';

enum ScheduleTab { upcoming, history, plan }

/// One progress bar: a caption, a right-aligned value, and the fraction used.
class BarData {
  const BarData({
    required this.label,
    required this.trailing,
    required this.value,
    required this.status,
    this.emphasizeTrailing = false,
  });

  final String label;
  final String trailing;
  final double value;
  final ServiceStatus status;

  /// Bold accent trailing text (the overdue percent).
  final bool emphasizeTrailing;
}

enum CardTag { none, overdueBy, partsOnHand }

/// Overdue and due-soon cards.
class UpcomingCard {
  const UpcomingCard({
    required this.itemId,
    required this.title,
    this.spec,
    required this.status,
    required this.tag,
    this.tagLabel,
    required this.bars,
    this.guideLine,
  });

  final String itemId;
  final String title;
  final String? spec;
  final ServiceStatus status;
  final CardTag tag;
  final String? tagLabel;
  final List<BarData> bars;

  /// "DIY guide · 35 min · 17 mm, 14 mm cup wrench". Null without a guide.
  final String? guideLine;

  /// "Log as done" / "Find a shop" are offered on overdue items only.
  bool get showActions => status == ServiceStatus.overdue;
}

/// Compact row for items that are not due yet.
class LaterRow {
  const LaterRow({required this.itemId, required this.title, required this.subtitle, required this.progress});

  final String itemId;
  final String title;
  final String subtitle;
  final double progress;
}

class HistoryRow {
  const HistoryRow({required this.id, required this.title, required this.subtitle, this.cost, required this.who});

  final String id;
  final String title;
  final String subtitle;
  final String? cost;

  /// Shop name, or "DIY".
  final String who;
}

class PlanRow {
  const PlanRow({required this.itemId, required this.title, required this.interval, required this.lastDone, this.nextDue});

  final String itemId;
  final String title;
  final String interval;
  final String lastDone;

  /// "Est. Dec 1, 2026"; null when no date can be projected.
  final String? nextDue;
}

/// Everything the Schedule screen shows, already formatted.
class ScheduleViewModel {
  const ScheduleViewModel({
    required this.vehicleLine,
    required this.overdueTitle,
    required this.overdue,
    required this.soonTitle,
    required this.soon,
    required this.later,
    required this.history,
    required this.plan,
  });

  final String vehicleLine;
  final String overdueTitle;
  final List<UpcomingCard> overdue;
  final String soonTitle;
  final List<UpcomingCard> soon;
  final List<LaterRow> later;
  final List<HistoryRow> history;
  final List<PlanRow> plan;

  bool get nothingUpcoming => overdue.isEmpty && soon.isEmpty && later.isEmpty;

  /// Null when there is no vehicle to show.
  static ScheduleViewModel? from({
    required GarageState garage,
    required ScheduleState schedule,
    required UserState user,
    Map<String, Guide> guides = const {},
  }) {
    final v = garage.selected;
    if (v == null) return null;
    final units = Units(user.unitSystem);
    final lead = user.reminders;

    UpcomingCard card(ScheduleEntry e) {
      final s = e.status;
      final overdue = s.status == ServiceStatus.overdue;
      return UpcomingCard(
        itemId: e.item.id,
        title: e.item.name,
        spec: e.item.spec,
        status: s.status,
        tag: overdue
            ? CardTag.overdueBy
            : e.parts.onHand
                ? CardTag.partsOnHand
                : CardTag.none,
        tagLabel: overdue ? overdueTag(s, units) : null,
        bars: overdue ? [_overdueBar(e.item, s, units)] : _dueBars(e.item, s, units),
        guideLine: _guideLine(guides[e.item.guideId], units),
      );
    }

    final namesById = {for (final e in schedule.entries) e.item.id: e.item.name};
    final plan = [...schedule.entries]..sort((a, b) {
        final x = a.estimate?.date, y = b.estimate?.date;
        if (x == null || y == null) return x == null ? (y == null ? 0 : 1) : -1;
        return x.compareTo(y);
      });

    return ScheduleViewModel(
      vehicleLine: v.displayName,
      overdueTitle: 'Overdue · ${schedule.overdue.length}',
      overdue: [for (final e in schedule.overdue) card(e)],
      soonTitle:
          'Due within ${units.formatDistance(lead.leadDistanceMiles)} / ${lead.leadTime.inDays} days',
      soon: [for (final e in schedule.dueSoon) card(e)],
      later: [
        for (final e in schedule.later)
          LaterRow(
            itemId: e.item.id,
            title: [e.item.name, if (e.item.spec != null) e.item.spec].join(' · '),
            subtitle: '${intervalLine(e.item, units)} · ${_leftLabel(e.status, units)}',
            progress: e.status.progress,
          ),
      ],
      history: [
        for (final l in schedule.history)
          HistoryRow(
            id: l.id,
            title: l.serviceItemIds.map((id) => namesById[id]).nonNulls.join(', ').ifEmpty('Service'),
            subtitle: '${formatDate(l.date)} · ${units.formatDistance(l.mileage)}',
            cost: l.costCents == null ? null : formatMoney(l.costCents!),
            who: l.shop ?? 'DIY',
          ),
      ],
      plan: [
        for (final e in plan)
          PlanRow(
            itemId: e.item.id,
            title: [e.item.name, if (e.item.spec != null) e.item.spec].join(' · '),
            interval: intervalLine(e.item, units),
            lastDone:
                'Last done ${formatDate(e.item.lastDoneDate)} · ${units.formatDistance(e.item.lastDoneMileage)}',
            nextDue: e.estimate == null ? null : 'Est. ${formatDate(e.estimate!.date)}',
          ),
      ],
    );
  }
}

extension on String {
  String ifEmpty(String fallback) => isEmpty ? fallback : this;
}

/// One bar for the dimension that is past due, with the percent used.
BarData _overdueBar(ServiceItem item, ItemStatus s, Units units) {
  final byDistance = overdueByDistance(s);
  return BarData(
    label: byDistance
        ? 'Distance · every ${units.formatDistance(item.distanceIntervalMiles!)}'
        : 'Time · every ${formatDuration(item.timeInterval!)}',
    trailing: '${(((byDistance ? s.distanceProgress : s.timeProgress) ?? s.progress) * 100).round()}%',
    value: 1,
    status: s.status,
    emphasizeTrailing: true,
  );
}

/// A bar per interval the item has, each with what is left.
List<BarData> _dueBars(ServiceItem item, ItemStatus s, Units units) => [
      if (item.distanceIntervalMiles != null && s.remainingMiles != null)
        BarData(
          label: units.formatDistance(item.distanceIntervalMiles!),
          trailing: '${Units.groupDigits(units.distance(s.remainingMiles!))} left',
          value: s.distanceProgress ?? 0,
          status: s.status,
        ),
      if (item.timeInterval != null && s.remainingDays != null)
        BarData(
          label: formatDuration(item.timeInterval!),
          trailing: '${s.remainingDays} d left',
          value: s.timeProgress ?? 0,
          status: s.status,
        ),
    ];

/// Remaining amount for the interval that is closest to coming due.
String _leftLabel(ItemStatus s, Units units) {
  final d = s.distanceProgress, t = s.timeProgress;
  final byDistance = s.remainingMiles != null && (s.remainingDays == null || (d ?? -1) >= (t ?? -1));
  return byDistance ? '${units.formatDistance(s.remainingMiles!)} left' : '${s.remainingDays} d left';
}

String? _guideLine(Guide? g, Units units) {
  if (g == null) return null;
  final m = g.duration.inMinutes;
  final time = m >= 60 ? '${m ~/ 60} h${m % 60 == 0 ? '' : ' ${m % 60} min'}' : '$m min';
  return ['DIY guide', time, if (g.tools.isNotEmpty) g.tools.join(', ')].join(' · ');
}
