import '../domain/domain.dart';
import '../domain/units.dart';
import 'format.dart';

typedef ReminderText = ({String title, String body});

/// Notification text. Technical and precise: exact amounts when the item is
/// already in the state, the threshold being crossed when it is projected.
ReminderText reminderCopy(PlannedReminder r, {required Units units, required ReminderSettings settings}) {
  final name = r.item.name;
  final parts = r.parts.onHand
      ? 'Parts are on your shelf.'
      : r.parts.short.isNotEmpty
          ? '${r.parts.short.length} ${r.parts.short.length == 1 ? 'part' : 'parts'} short.'
          : null;
  String body(String detail) => [r.vehicle.model, if (parts == null) detail else '$detail $parts'].join(' · ');

  switch (r.kind) {
    case ReminderKind.dueSoon:
      if (r.current) {
        final due = dueLine(r.status, units); // "In 786 mi or 23 days"
        return (title: '$name due ${due[0].toLowerCase()}${due.substring(1)}', body: body('Due soon.'));
      }
      final within = r.basis == DueBasis.distance
          ? units.formatDistance(settings.leadDistanceMiles)
          : '${settings.leadTime.inDays} days';
      return (title: '$name due in $within', body: body('Due soon.'));
    case ReminderKind.overdue:
      return (
        title: '$name is overdue',
        body: body(r.current ? '${dueLine(r.status, units)}.' : 'Interval reached.'),
      );
  }
}

/// Notification for campaigns that appeared since the last check.
ReminderText recallCopy(Vehicle vehicle, List<Recall> found) {
  final first = found.reduce((a, b) => Recall.compare(a, b) <= 0 ? a : b);
  final title = found.length == 1 ? 'New recall' : '${found.length} new recalls';
  final detail = first.parkIt
      ? 'NHTSA advises not driving affected vehicles.'
      : first.component ?? first.summary;
  return (title: '$title for ${vehicle.year} ${vehicle.make} ${vehicle.model}', body: detail);
}
