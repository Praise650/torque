class Part {
  const Part({
    required this.id,
    required this.name,
    this.partNumber,
    required this.quantity,
    this.unit = 'ea',
    this.compatibleVehicleIds = const [],
  });

  final String id;
  final String name;
  final String? partNumber;
  final int quantity;

  /// e.g. "qt", "ea".
  final String unit;
  final List<String> compatibleVehicleIds;

  Part copyWith({int? quantity}) => Part(
        id: id,
        name: name,
        partNumber: partNumber,
        quantity: quantity ?? this.quantity,
        unit: unit,
        compatibleVehicleIds: compatibleVehicleIds,
      );
}
