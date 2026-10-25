class ServiceLogEntry {
  const ServiceLogEntry({
    required this.id,
    required this.vehicleId,
    required this.date,
    required this.mileage,
    required this.serviceItemIds,
    this.costCents,
    this.shop,
    this.receiptPaths = const [],
    this.notes,
  });

  final String id;
  final String vehicleId;
  final DateTime date;
  final int mileage;
  final List<String> serviceItemIds;

  /// Total cost in minor units (avoids float rounding).
  final int? costCents;

  /// Null for DIY.
  final String? shop;
  final List<String> receiptPaths;
  final String? notes;

  bool get isDiy => shop == null;
}
