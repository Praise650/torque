import '../../domain/domain.dart';
import '../../domain/units.dart';
import '../format.dart';

enum VehicleTab { specs, mods }

class SpecCell {
  const SpecCell(this.label, this.value);

  final String label;

  /// "—" when not set.
  final String value;
}

class ModRow {
  const ModRow({required this.id, required this.title, required this.subtitle});

  final String id;
  final String title;

  /// "Installed at 39,800 mi · adds Brake pad check".
  final String subtitle;
}

/// Everything the Vehicle details screen shows, already formatted.
class VehicleDetailsViewModel {
  const VehicleDetailsViewModel({
    required this.title,
    required this.idLine,
    required this.specs,
    required this.mods,
  });

  final String title;

  /// "VIN JM1… · TRQ 2020" (plate omitted when unset).
  final String idLine;
  final List<SpecCell> specs;

  /// Newest install first.
  final List<ModRow> mods;

  static VehicleDetailsViewModel from(Vehicle v, UnitSystem system) {
    final units = Units(system);
    final s = v.specs;
    String join(List<String?> parts) {
      final present = parts.whereType<String>().where((p) => p.isNotEmpty).toList();
      return present.isEmpty ? '—' : present.join(' · ');
    }

    String pressure(int? psi) => psi == null ? '—' : '${units.pressure(psi)}';
    final hasPressure = s.pressureFront != null || s.pressureRear != null;

    final mods = [...v.mods]..sort((a, b) => b.installedOn.compareTo(a.installedOn));

    return VehicleDetailsViewModel(
      title: v.displayName,
      idLine: ['VIN ${v.vin}', if (v.plate != null && v.plate!.isNotEmpty) v.plate].join(' · '),
      specs: [
        SpecCell('Engine', join([s.engine, s.output])),
        SpecCell('Transmission', join([s.transmission])),
        SpecCell('Engine oil', join([s.oilSpec])),
        SpecCell('Coolant', join([s.coolant])),
        SpecCell('Tires (fitted)', join([s.tires])),
        SpecCell(
          'Pressure F / R',
          hasPressure ? '${pressure(s.pressureFront)} / ${pressure(s.pressureRear)} ${units.pressureUnit}' : '—',
        ),
      ],
      mods: [
        for (final m in mods)
          ModRow(
            id: m.id,
            title: m.name,
            subtitle: [
              m.installedAtMileage == null
                  ? 'Installed ${formatDate(m.installedOn)}'
                  : 'Installed at ${units.formatDistance(m.installedAtMileage!)}',
              if (m.scheduleAdditions.isNotEmpty) 'adds ${m.scheduleAdditions.map((t) => t.name).join(', ')}',
            ].join(' · '),
          ),
      ],
    );
  }
}
