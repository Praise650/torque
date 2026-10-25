import '../../domain/domain.dart';
import '../../domain/units.dart';
import '../../state/garage_cubit.dart';
import '../../state/parts_cubit.dart';
import '../../state/user_cubit.dart';
import '../format.dart';

enum PartsTab { shelf, guides }

class FilterChipData {
  const FilterChipData(this.vehicleId, this.label, {required this.selected});

  /// Null for "All cars".
  final String? vehicleId;
  final String label;
  final bool selected;
}

/// "Needs restock" row: the shelf can't cover a due or overdue service.
class RestockRow {
  const RestockRow({required this.partId, required this.quantity, required this.title, required this.subtitle});

  final String partId;
  final int quantity;
  final String title;
  final String subtitle;
}

/// A part reserved by an upcoming service. [short] when the shelf has less
/// than the service needs.
class ReservedRow {
  const ReservedRow({
    required this.partId,
    required this.quantity,
    required this.title,
    this.detail,
    this.detailMono = false,
    required this.short,
  });

  final String partId;
  final int quantity;
  final String title;
  final String? detail;

  /// Part numbers render in monospace.
  final bool detailMono;
  final bool short;
}

class ReservedGroup {
  const ReservedGroup({required this.title, required this.rows});

  final String title;
  final List<ReservedRow> rows;
}

/// A shelf part that no displayed service reserves.
class ShelfRow {
  const ShelfRow({required this.partId, required this.quantity, required this.title, this.partNumber});

  final String partId;
  final int quantity;
  final String title;
  final String? partNumber;
}

class GuideCardData {
  const GuideCardData({required this.id, required this.title, required this.meta, required this.partsLine, required this.partsOk});

  final String id;
  final String title;
  final String meta;

  /// "All parts on shelf" or "Missing: Oil filter".
  final String partsLine;
  final bool partsOk;
}

/// Everything the Parts & DIY screen shows, already formatted.
class PartsViewModel {
  const PartsViewModel({
    required this.chips,
    required this.shelfCount,
    required this.restock,
    required this.reserved,
    required this.other,
    required this.guides,
  });

  final List<FilterChipData> chips;
  final int shelfCount;
  final List<RestockRow> restock;
  final List<ReservedGroup> reserved;
  final List<ShelfRow> other;
  final List<GuideCardData> guides;

  bool get shelfEmpty => shelfCount == 0;

  /// [vehicleFilter] is a vehicle id, or null for all cars.
  static PartsViewModel from({
    required PartsState parts,
    required GarageState garage,
    required UserState user,
    List<Guide> guides = const [],
    String? vehicleFilter,
  }) {
    final units = Units(user.unitSystem);
    final vehicles = {for (final v in garage.vehicles) v.id: v};
    final multi = garage.vehicles.length > 1;

    bool fits(Part p) =>
        vehicleFilter == null || p.compatibleVehicleIds.isEmpty || p.compatibleVehicleIds.contains(vehicleFilter);
    final shelf = parts.shelf.where(fits).toList();
    final byId = {for (final p in parts.shelf) p.id: p};
    final entries = [
      for (final e in parts.entries)
        if (vehicleFilter == null || e.item.vehicleId == vehicleFilter) e,
    ];

    String partTitle(Part p) => p.unit == 'ea' ? p.name : '${p.name} · ${p.unit}';

    final restock = <RestockRow>[];
    for (final p in parts.needsRestock) {
      for (final e in entries) {
        if (e.status.status == ServiceStatus.ok) continue;
        final req = e.item.parts.where((r) => r.partId == p.id && p.quantity < r.quantity).firstOrNull;
        if (req == null) continue;
        final need = p.unit == 'ea' ? '${req.quantity}' : '${req.quantity} ${p.unit}';
        restock.add(RestockRow(
          partId: p.id,
          quantity: p.quantity,
          title: [p.name, if (p.partNumber != null) p.partNumber].join(' · '),
          subtitle:
              'Need $need for ${e.item.name} (${e.status.status == ServiceStatus.overdue ? 'overdue' : 'due soon'})',
        ));
        break;
      }
    }

    final reservedIds = <String>{};
    final groups = <ReservedGroup>[];
    for (final e in entries) {
      final rows = <ReservedRow>[];
      for (final r in e.item.parts) {
        final p = byId[r.partId];
        if (p == null) continue;
        reservedIds.add(p.id);
        rows.add(ReservedRow(
          partId: p.id,
          quantity: p.quantity,
          title: partTitle(p),
          detail: p.partNumber ?? (r.quantity > 1 ? 'uses ${r.quantity} per service' : null),
          detailMono: p.partNumber != null,
          short: p.quantity < r.quantity,
        ));
      }
      if (rows.isEmpty) continue;
      final due = dueLine(e.status, units);
      final car = multi && vehicleFilter == null ? vehicles[e.item.vehicleId]?.model : null;
      groups.add(ReservedGroup(
        title: [
          'Reserved for ${e.item.name}',
          if (car != null) car,
          '${due[0].toLowerCase()}${due.substring(1)}',
        ].join(' · '),
        rows: rows,
      ));
    }

    return PartsViewModel(
      chips: [
        FilterChipData(null, 'All cars', selected: vehicleFilter == null),
        for (final v in garage.vehicles) FilterChipData(v.id, v.model, selected: vehicleFilter == v.id),
      ],
      shelfCount: shelf.length,
      restock: restock,
      reserved: groups,
      other: [
        for (final p in shelf)
          if (!reservedIds.contains(p.id))
            ShelfRow(partId: p.id, quantity: p.quantity, title: partTitle(p), partNumber: p.partNumber),
      ],
      guides: [
        for (final g in guides)
          if (vehicleFilter == null || g.fits(vehicleFilter)) _guideCard(g, byId),
      ],
    );
  }
}

GuideCardData _guideCard(Guide g, Map<String, Part> shelf) {
  final missing = [
    for (final id in g.partIds)
      if ((shelf[id]?.quantity ?? 0) < 1) shelf[id]?.name ?? 'a part',
  ];
  final m = g.duration.inMinutes;
  return GuideCardData(
    id: g.id,
    title: g.title,
    meta: [
      m >= 60 ? '${m ~/ 60} h${m % 60 == 0 ? '' : ' ${m % 60} min'}' : '$m min',
      switch (g.difficulty) {
        GuideDifficulty.easy => 'Easy',
        GuideDifficulty.moderate => 'Moderate',
        GuideDifficulty.hard => 'Hard',
      },
      '${g.steps.length} steps',
    ].join(' · '),
    partsLine: g.partIds.isEmpty
        ? 'No parts needed'
        : missing.isEmpty
            ? 'All parts on shelf'
            : 'Missing: ${missing.join(', ')}',
    partsOk: missing.isEmpty,
  );
}
