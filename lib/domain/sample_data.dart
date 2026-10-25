import 'domain.dart';

/// In-memory seed data mirroring the design mocks. All values are sample
/// data; replace with a real repository in the local-data step.
class SampleData {
  SampleData({DateTime? today}) : today = today ?? DateTime(2026, 10, 8);

  final DateTime today;

  User get user => const User(
        id: 'u1',
        name: 'Edith Okafor',
        email: 'edith@example.com',
        city: 'Austin, TX',
      );

  Vehicle get mx5 => Vehicle(
        id: 'v-mx5',
        vin: 'JM1NDAM75L0100001',
        year: 2020,
        make: 'Mazda',
        model: 'MX-5 RF',
        trim: 'Grand Touring',
        powertrain: Powertrain.gas,
        specs: const VehicleSpecs(
          engine: '2.0L SKYACTIV-G',
          output: '181 hp',
          transmission: '6-speed manual',
          oilSpec: '0W-20',
          tires: '205/45R17',
          pressureFront: 33,
          pressureRear: 33,
        ),
        odometerMiles: 41200,
        odometerSource: OdometerSource.obd,
        lastSync: today.subtract(const Duration(minutes: 12)),
        plate: 'TRQ 2020',
        odometerHistory: [
          OdometerReading(today.subtract(const Duration(days: 180)), 38000),
          OdometerReading(today, 41200),
        ],
        mods: [
          Mod(
            id: 'mod-pads',
            name: 'Performance brake pads',
            installedOn: today.subtract(const Duration(days: 120)),
            installedAtMileage: 39800,
            scheduleAdditions: const [
              ServiceItemTemplate(
                key: 'pad-check',
                name: 'Brake pad check',
                category: ServiceCategory.brakes,
                distanceIntervalMiles: 30000,
              ),
            ],
          ),
        ],
      );

  Vehicle get ioniq5 => Vehicle(
        id: 'v-ioniq5',
        vin: 'KM8KRDAF5PU000001',
        year: 2023,
        make: 'Hyundai',
        model: 'Ioniq 5',
        trim: 'SEL AWD',
        powertrain: Powertrain.ev,
        odometerMiles: 12400,
        odometerSource: OdometerSource.connectedCar,
      );

  List<Vehicle> get vehicles => [mx5, ioniq5];

  List<Part> get parts => const [
        Part(
          id: 'p-oil',
          name: 'Mobil 1 0W-20',
          partNumber: 'MOB-0W20-5Q',
          quantity: 1,
          unit: 'jug',
          compatibleVehicleIds: ['v-mx5'],
        ),
        Part(
          id: 'p-oil-filter',
          name: 'Oil filter',
          partNumber: 'PE01-14-302A',
          quantity: 0,
          compatibleVehicleIds: ['v-mx5'],
        ),
        Part(
          id: 'p-cabin',
          name: 'Cabin air filter',
          partNumber: 'CAB-IONIQ-5',
          quantity: 1,
          compatibleVehicleIds: ['v-ioniq5'],
        ),
      ];

  /// MX-5 schedule with oil change overdue and parts attached.
  List<ServiceItem> get mx5Schedule {
    final base = buildSchedule(mx5, today: today);
    return [
      for (final i in base)
        if (i.category == ServiceCategory.oil)
          ServiceItem(
            id: i.id,
            vehicleId: i.vehicleId,
            name: i.name,
            spec: '0W-20 · 4.5 qt',
            category: i.category,
            distanceIntervalMiles: i.distanceIntervalMiles,
            timeInterval: i.timeInterval,
            lastDoneMileage: 35800,
            lastDoneDate: today.subtract(const Duration(days: 221)),
            parts: const [PartRequirement('p-oil'), PartRequirement('p-oil-filter')],
            guideId: 'g-oil',
          )
        else
          i,
    ];
  }

  List<ServiceItem> get ioniq5Schedule => buildSchedule(ioniq5, today: today);

  List<Recall> get recalls => [
        Recall(
          campaignId: '24V-118',
          vehicleId: 'v-mx5',
          summary: 'Fuel pump may fail, causing engine stall.',
          reportedOn: DateTime(2026, 9, 30),
        ),
      ];

  List<Guide> get guides => const [
        Guide(
          id: 'g-oil',
          title: 'Engine oil & filter change',
          kicker: 'ND2 · 2.0 SKYACTIV-G',
          fitment: ['v-mx5'],
          duration: Duration(minutes: 45),
          torqueSpecs: [
            TorqueSpec('Drain plug', 39),
            TorqueSpec('Oil filter', 12),
          ],
          tools: ['Socket set', 'Torque wrench', 'Drain pan'],
          partIds: ['p-oil', 'p-oil-filter'],
          steps: [
            GuideStep('Warm the engine'),
            GuideStep('Drain the oil'),
            GuideStep('Replace the filter'),
            GuideStep('Refill and check level'),
          ],
        ),
      ];
}
