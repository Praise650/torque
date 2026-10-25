import 'enums.dart';


/// A part needed by a service, and how many units one job consumes.
class PartRequirement {
  const PartRequirement(this.partId, {this.quantity = 1});

  final String partId;
  final int quantity;
}

/// Recurring maintenance item. At least one of the two intervals is set;
/// when both are, whichever comes first applies.
class ServiceItem {
  ServiceItem({
    required this.id,
    required this.vehicleId,
    required this.name,
    this.spec,
    this.category = ServiceCategory.other,
    this.distanceIntervalMiles,
    this.timeInterval,
    required this.lastDoneMileage,
    required this.lastDoneDate,
    this.parts = const [],
    this.guideId,
    this.sourceModId,
  }) : assert(
          distanceIntervalMiles != null || timeInterval != null,
          'A service item needs a distance interval, a time interval, or both',
        );

  final String id;
  final String vehicleId;
  final String name;

  /// Fluid type / part line shown under the name.
  final String? spec;
  final ServiceCategory category;
  final int? distanceIntervalMiles;
  final Duration? timeInterval;
  final int lastDoneMileage;
  final DateTime lastDoneDate;
  final List<PartRequirement> parts;
  final String? guideId;

  /// Set when the item was added by a modification.
  final String? sourceModId;

  ServiceItem copyWith({
    String? name,
    String? spec,
    int? distanceIntervalMiles,
    Duration? timeInterval,
    int? lastDoneMileage,
    DateTime? lastDoneDate,
    List<PartRequirement>? parts,
    String? guideId,
  }) =>
      ServiceItem(
        id: id,
        vehicleId: vehicleId,
        name: name ?? this.name,
        spec: spec ?? this.spec,
        category: category,
        distanceIntervalMiles: distanceIntervalMiles ?? this.distanceIntervalMiles,
        timeInterval: timeInterval ?? this.timeInterval,
        lastDoneMileage: lastDoneMileage ?? this.lastDoneMileage,
        lastDoneDate: lastDoneDate ?? this.lastDoneDate,
        parts: parts ?? this.parts,
        guideId: guideId ?? this.guideId,
        sourceModId: sourceModId,
      );
}

/// Blueprint for a [ServiceItem]; used by powertrain rule sets and mods.
class ServiceItemTemplate {
  const ServiceItemTemplate({
    required this.key,
    required this.name,
    this.spec,
    required this.category,
    this.distanceIntervalMiles,
    this.timeInterval,
  }) : assert(distanceIntervalMiles != null || timeInterval != null);

  final String key;
  final String name;
  final String? spec;
  final ServiceCategory category;
  final int? distanceIntervalMiles;
  final Duration? timeInterval;

  ServiceItem instantiate({
    required String id,
    required String vehicleId,
    required int currentMileage,
    required DateTime today,
    String? sourceModId,
  }) =>
      ServiceItem(
        id: id,
        vehicleId: vehicleId,
        name: name,
        spec: spec,
        category: category,
        distanceIntervalMiles: distanceIntervalMiles,
        timeInterval: timeInterval,
        lastDoneMileage: currentMileage,
        lastDoneDate: today,
        sourceModId: sourceModId,
      );
}
