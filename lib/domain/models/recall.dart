import 'enums.dart';

class Recall {
  const Recall({
    required this.campaignId,
    required this.vehicleId,
    required this.summary,
    this.status = RecallStatus.open,
    this.reportedOn,
    this.component,
    this.consequence,
    this.remedy,
    this.parkIt = false,
    this.parkOutside = false,
  });

  /// e.g. "24V695000".
  final String campaignId;
  final String vehicleId;
  final String summary;

  /// Resolved means the owner marked it as done.
  final RecallStatus status;
  final DateTime? reportedOn;

  /// e.g. "AIR BAGS: CONTROL MODULE".
  final String? component;
  final String? consequence;
  final String? remedy;

  /// NHTSA advises not driving affected vehicles.
  final bool parkIt;

  /// NHTSA advises parking affected vehicles outside (fire risk).
  final bool parkOutside;

  bool get isOpen => status == RecallStatus.open;

  /// "24V-695" for "24V695000"; other forms are shown as they are.
  String get shortId {
    final m = RegExp(r'^(\d{2}[A-Z])(\d{3})000$').firstMatch(campaignId);
    return m == null ? campaignId : '${m[1]}-${m[2]}';
  }

  /// Open before done, "do not drive" first, then newest.
  static int compare(Recall a, Recall b) {
    int flag(bool first, bool second) => first == second ? 0 : (first ? -1 : 1);
    var c = flag(a.isOpen, b.isOpen);
    if (c == 0) c = flag(a.parkIt, b.parkIt);
    if (c == 0) c = (b.reportedOn ?? DateTime(0)).compareTo(a.reportedOn ?? DateTime(0));
    return c != 0 ? c : a.campaignId.compareTo(b.campaignId);
  }
}
