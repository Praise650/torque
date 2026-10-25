import 'enums.dart';

class Recall {
  const Recall({
    required this.campaignId,
    required this.vehicleId,
    required this.summary,
    this.status = RecallStatus.open,
    this.reportedOn,
  });

  /// e.g. "24V-118".
  final String campaignId;
  final String vehicleId;
  final String summary;
  final RecallStatus status;
  final DateTime? reportedOn;

  bool get isOpen => status == RecallStatus.open;
}
