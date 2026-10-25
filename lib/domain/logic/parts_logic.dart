import '../models/enums.dart';
import '../models/part.dart';
import '../models/service_item.dart';

/// Whether the shelf covers everything a service needs.
class PartsAvailability {
  const PartsAvailability({required this.required, required this.short});

  final List<PartRequirement> required;

  /// Requirements the shelf can't cover (missing or insufficient).
  final List<PartRequirement> short;

  /// "Parts on hand". False when the service needs no parts.
  bool get onHand => required.isNotEmpty && short.isEmpty;
}

PartsAvailability partsAvailability(ServiceItem item, List<Part> shelf) {
  final byId = {for (final p in shelf) p.id: p};
  final short = [
    for (final r in item.parts)
      if ((byId[r.partId]?.quantity ?? 0) < r.quantity) r,
  ];
  return PartsAvailability(required: item.parts, short: short);
}

/// Quantity of [part] reserved across [items]. Pass only items that are
/// still scheduled (not yet logged).
int reservedQuantity(Part part, Iterable<ServiceItem> items) => items
    .expand((i) => i.parts)
    .where((r) => r.partId == part.id)
    .fold(0, (sum, r) => sum + r.quantity);

/// Parts to reorder: those whose shelf quantity can't cover an item that is
/// due soon or overdue. Includes qty-0 parts (the "Needs restock" row).
List<Part> partsNeedingRestock({
  required Map<ServiceItem, ServiceStatus> itemStatuses,
  required List<Part> shelf,
}) {
  final byId = {for (final p in shelf) p.id: p};
  final ids = <String>{};
  for (final e in itemStatuses.entries) {
    if (e.value == ServiceStatus.ok) continue;
    for (final r in e.key.parts) {
      final part = byId[r.partId];
      if (part != null && part.quantity < r.quantity) ids.add(part.id);
    }
  }
  return [for (final p in shelf) if (ids.contains(p.id)) p];
}

/// Result of consuming parts for a logged service.
class ConsumeResult {
  const ConsumeResult(this.shelf, this.depleted);

  final List<Part> shelf;

  /// Parts that hit quantity 0 because of this consumption (restock trigger).
  final List<Part> depleted;
}

/// Decrements the shelf by what [items] require, clamped at 0.
ConsumeResult consumeParts(List<Part> shelf, Iterable<ServiceItem> items) {
  final needed = <String, int>{};
  for (final item in items) {
    for (final r in item.parts) {
      needed.update(r.partId, (q) => q + r.quantity, ifAbsent: () => r.quantity);
    }
  }
  final depleted = <Part>[];
  final updated = [
    for (final p in shelf)
      if (needed.containsKey(p.id))
        () {
          final next = p.quantity - needed[p.id]!;
          final q = next < 0 ? 0 : next;
          final np = p.copyWith(quantity: q);
          if (q == 0 && p.quantity > 0) depleted.add(np);
          return np;
        }()
      else
        p,
  ];
  return ConsumeResult(updated, depleted);
}
