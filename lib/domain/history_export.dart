import 'domain.dart';
import 'units.dart';

/// One vehicle's log, ready to write out.
class VehicleHistory {
  const VehicleHistory(this.vehicle, this.visits);

  final Vehicle vehicle;

  /// Oldest first.
  final List<ServiceVisit> visits;
}

class ServiceVisit {
  const ServiceVisit(this.entry, this.services);

  final ServiceLogEntry entry;

  /// Names of the services done.
  final List<String> services;
}

/// Shown for a logged item that has since been removed from the schedule.
const removedItemName = 'Removed item';

VehicleHistory buildHistory(
  Vehicle vehicle,
  List<ServiceLogEntry> log,
  List<ServiceItem> items,
) {
  final names = {for (final i in items) i.id: i.name};
  final entries = [...log]
    ..sort((a, b) {
      final c = a.date.compareTo(b.date);
      return c != 0 ? c : a.mileage.compareTo(b.mileage);
    });
  return VehicleHistory(vehicle, [
    for (final e in entries)
      ServiceVisit(e, [for (final id in e.serviceItemIds) names[id] ?? removedItemName]),
  ]);
}

/// "2026-03-09".
String isoDate(DateTime d) =>
    '${d.year}-${'${d.month}'.padLeft(2, '0')}-${'${d.day}'.padLeft(2, '0')}';

/// RFC 4180 CSV, one row per visit. Starts with a byte order mark so
/// spreadsheets read it as UTF-8.
String historyCsv(List<VehicleHistory> histories, Units units) {
  String cell(String s) {
    // A leading =, +, - or @ would be run as a formula by a spreadsheet.
    final safe = s.startsWith(RegExp(r'[=+\-@\t\r]')) ? "'$s" : s;
    return safe.contains(RegExp(r'[",\r\n]')) ? '"${safe.replaceAll('"', '""')}"' : safe;
  }

  final rows = [
    ['Vehicle', 'VIN', 'Date', 'Odometer (${units.distanceUnit})', 'Services', 'Done by', 'Cost', 'Notes'],
    for (final h in histories)
      for (final v in h.visits)
        [
          h.vehicle.displayName,
          h.vehicle.vin,
          isoDate(v.entry.date),
          '${units.distance(v.entry.mileage)}',
          v.services.join('; '),
          v.entry.shop ?? 'DIY',
          v.entry.costCents == null ? '' : (v.entry.costCents! / 100).toStringAsFixed(2),
          v.entry.notes ?? '',
        ],
  ];
  return '\uFEFF${rows.map((r) => '${r.map(cell).join(',')}\r\n').join()}';
}
