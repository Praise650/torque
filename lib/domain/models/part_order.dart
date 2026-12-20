enum OrderStatus { ordered, shipped, received, cancelled }

extension OrderStatusX on OrderStatus {
  /// Still on its way: counts as "on order" for restock.
  bool get isOpen => this == OrderStatus.ordered || this == OrderStatus.shipped;
}

/// A purchase the user placed (or plans to track) for a part. The app does
/// not buy anything: this is a log of what is on its way, kept by the user.
class PartOrder {
  const PartOrder({
    required this.id,
    this.partId,
    required this.partName,
    required this.quantity,
    this.unit = 'ea',
    this.vendor,
    this.priceCents,
    required this.orderedOn,
    this.expectedOn,
    this.receivedOn,
    this.status = OrderStatus.ordered,
    this.notes,
  });

  final String id;

  /// The shelf part this restocks. Null for a one-off item, or after the part
  /// was deleted (the order keeps [partName]).
  final String? partId;

  /// Kept on the order so history still reads right if the part goes away.
  final String partName;
  final int quantity;
  final String unit;
  final String? vendor;

  /// Total paid, in minor units.
  final int? priceCents;
  final DateTime orderedOn;
  final DateTime? expectedOn;
  final DateTime? receivedOn;
  final OrderStatus status;
  final String? notes;

  bool get isOpen => status.isOpen;

  /// Open and past its expected date.
  bool isLate(DateTime now) {
    final due = expectedOn;
    if (!isOpen || due == null) return false;
    final today = DateTime(now.year, now.month, now.day);
    return DateTime(due.year, due.month, due.day).isBefore(today);
  }

  PartOrder copyWith({
    String? partId,
    String? partName,
    int? quantity,
    String? unit,
    String? vendor,
    int? priceCents,
    DateTime? orderedOn,
    DateTime? expectedOn,
    DateTime? receivedOn,
    OrderStatus? status,
    String? notes,
  }) => PartOrder(
    id: id,
    partId: partId ?? this.partId,
    partName: partName ?? this.partName,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    vendor: vendor ?? this.vendor,
    priceCents: priceCents ?? this.priceCents,
    orderedOn: orderedOn ?? this.orderedOn,
    expectedOn: expectedOn ?? this.expectedOn,
    receivedOn: receivedOn ?? this.receivedOn,
    status: status ?? this.status,
    notes: notes ?? this.notes,
  );
}
