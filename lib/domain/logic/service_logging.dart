import '../models/part.dart';
import '../models/service_item.dart';
import '../models/service_log_entry.dart';
import 'parts_logic.dart';

class LogResult {
  const LogResult({required this.items, required this.shelf, required this.depleted});

  final List<ServiceItem> items;
  final List<Part> shelf;
  final List<Part> depleted;
}

/// Applies a logged service: resets last-done on each logged item and
/// consumes its reserved parts from the shelf.
LogResult applyServiceLog(
  ServiceLogEntry entry, {
  required List<ServiceItem> items,
  required List<Part> shelf,
}) {
  final logged = items.where((i) => entry.serviceItemIds.contains(i.id)).toList();
  final consumed = consumeParts(shelf, logged);
  return LogResult(
    items: [
      for (final i in items)
        entry.serviceItemIds.contains(i.id)
            ? i.copyWith(lastDoneMileage: entry.mileage, lastDoneDate: entry.date)
            : i,
    ],
    shelf: consumed.shelf,
    depleted: consumed.depleted,
  );
}
