import '../domain/domain.dart';
import '../domain/units.dart';
import '../theme/tokens.dart';

extension ServiceStatusUi on ServiceStatus {
  TorqueStatus get ui => switch (this) {
        ServiceStatus.overdue => TorqueStatus.overdue,
        ServiceStatus.soon => TorqueStatus.soon,
        ServiceStatus.ok => TorqueStatus.ok,
      };
}

String sourceLabel(OdometerSource s) => switch (s) {
      OdometerSource.obd => 'OBD-II',
      OdometerSource.connectedCar => 'Connected car',
      OdometerSource.manual => 'Manual entry',
    };

/// "just now", "12 min ago", "3 h ago", "2 d ago".
String formatAgo(DateTime then, DateTime now) {
  final d = now.difference(then);
  if (d.inMinutes < 1) return 'just now';
  if (d.inMinutes < 60) return '${d.inMinutes} min ago';
  if (d.inHours < 24) return '${d.inHours} h ago';
  return '${d.inDays} d ago';
}

String _days(int n) => '$n ${n == 1 ? 'day' : 'days'}';

/// True when distance is the dimension to report for an overdue item: it is
/// past due and either time is not, or distance is further over its interval.
bool overdueByDistance(ItemStatus s) {
  final milesOver = s.remainingMiles != null && s.remainingMiles! < 0;
  final daysOver = s.remainingDays != null && s.remainingDays! < 0;
  return milesOver && (!daysOver || (s.distanceProgress ?? 0) >= (s.timeProgress ?? 0));
}

/// "Overdue 41 days", "In 786 mi or 23 days", "In 2,310 mi".
/// Overdue shows only the dimension that is past due (the worse one if both).
String dueLine(ItemStatus s, Units units) {
  final miles = s.remainingMiles, days = s.remainingDays;

  if (s.status == ServiceStatus.overdue) {
    return overdueByDistance(s)
        ? 'Overdue ${units.formatDistance(-miles!)}'
        : 'Overdue ${_days(-days!)}';
  }

  final parts = [
    if (miles != null) units.formatDistance(miles),
    if (days != null) _days(days),
  ];
  return 'In ${parts.join(' or ')}';
}

/// Compact overdue amount for a tag: "+41 d", "+312 mi".
String overdueTag(ItemStatus s, Units units) => overdueByDistance(s)
    ? '+${units.formatDistance(-s.remainingMiles!)}'
    : '+${-s.remainingDays!} d';

/// "24 mo", "6 mo", "45 d". Whole months from 60 days up.
String formatDuration(Duration d) {
  final days = d.inDays;
  if (days < 60) return '$days d';
  return '${(days / 30.4375).round()} mo';
}

/// "Every 5,000 mi or 6 mo".
String intervalLine(ServiceItem item, Units units) {
  final parts = [
    if (item.distanceIntervalMiles != null) units.formatDistance(item.distanceIntervalMiles!),
    if (item.timeInterval != null) formatDuration(item.timeInterval!),
  ];
  return 'Every ${parts.join(' or ')}';
}

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

/// "Mar 3, 2026".
String formatDate(DateTime d) => '${_months[d.month - 1]} ${d.day}, ${d.year}';

/// "$89.00" from minor units.
String formatMoney(int cents) {
  final whole = Units.groupDigits(cents ~/ 100);
  return '\$$whole.${(cents % 100).toString().padLeft(2, '0')}';
}

/// Whole number from user input, ignoring thousands separators and spaces
/// ("41,200" -> 41200). Null for empty or non-numeric input.
int? parseWholeNumber(String text) {
  final cleaned = text.replaceAll(RegExp(r'[,\s]'), '');
  return RegExp(r'^\d+$').hasMatch(cleaned) ? int.parse(cleaned) : null;
}

/// Minor units from a money field ("89", "89.5", "\$1,234.05" -> 8900, 8950,
/// 123405). Null for empty or invalid input (more than two decimals, signs).
int? parseCostCents(String text) {
  final m = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$').firstMatch(text.replaceAll(RegExp(r'[,\s$]'), ''));
  if (m == null) return null;
  return int.parse(m[1]!) * 100 + int.parse((m[2] ?? '').padRight(2, '0'));
}

/// "29 ft·lb" or "39 N·m", by unit system.
String formatTorque(TorqueSpec s, Units units) =>
    units.isMetric ? '${s.newtonMetres.round()} N·m' : '${s.footPounds.round()} ft·lb';
