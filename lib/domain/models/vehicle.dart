import 'enums.dart';
import 'service_item.dart';

class VehicleSpecs {
  const VehicleSpecs({
    this.engine,
    this.output,
    this.transmission,
    this.oilSpec,
    this.coolant,
    this.tires,
    this.pressureFront,
    this.pressureRear,
  });

  final String? engine;
  final String? output;
  final String? transmission;
  final String? oilSpec;
  final String? coolant;
  final String? tires;

  /// PSI.
  final int? pressureFront;
  final int? pressureRear;
}

/// A modification; may add maintenance items to the schedule.
class Mod {
  const Mod({
    required this.id,
    required this.name,
    required this.installedOn,
    this.installedAtMileage,
    this.scheduleAdditions = const [],
  });

  final String id;
  final String name;
  final DateTime installedOn;
  final int? installedAtMileage;
  final List<ServiceItemTemplate> scheduleAdditions;
}

class OdometerReading {
  const OdometerReading(this.date, this.miles);

  final DateTime date;
  final int miles;
}

class Vehicle {
  const Vehicle({
    required this.id,
    required this.vin,
    required this.year,
    required this.make,
    required this.model,
    this.trim,
    required this.powertrain,
    this.specs = const VehicleSpecs(),
    required this.odometerMiles,
    this.odometerSource = OdometerSource.manual,
    this.lastSync,
    this.plate,
    this.mods = const [],
    this.odometerHistory = const [],
  });

  final String id;
  final String vin;
  final int year;
  final String make;
  final String model;
  final String? trim;
  final Powertrain powertrain;
  final VehicleSpecs specs;
  final int odometerMiles;
  final OdometerSource odometerSource;
  final DateTime? lastSync;
  final String? plate;
  final List<Mod> mods;

  /// Oldest first. Feeds the average miles/month estimate.
  final List<OdometerReading> odometerHistory;

  String get displayName => '$year $make $model';

  bool get isEv => powertrain == Powertrain.ev;

  Vehicle copyWith({
    int? odometerMiles,
    OdometerSource? odometerSource,
    DateTime? lastSync,
    List<Mod>? mods,
    List<OdometerReading>? odometerHistory,
  }) =>
      Vehicle(
        id: id,
        vin: vin,
        year: year,
        make: make,
        model: model,
        trim: trim,
        powertrain: powertrain,
        specs: specs,
        odometerMiles: odometerMiles ?? this.odometerMiles,
        odometerSource: odometerSource ?? this.odometerSource,
        lastSync: lastSync ?? this.lastSync,
        plate: plate,
        mods: mods ?? this.mods,
        odometerHistory: odometerHistory ?? this.odometerHistory,
      );
}
