import 'package:drift/drift.dart';

import '../../domain/domain.dart';
import '../../domain/repositories.dart';
import '../db/app_database.dart';
import 'drift_parts_repository.dart';
import 'mappers.dart';

class DriftServiceRepository implements ServiceRepository {
  DriftServiceRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<ServiceItem>> watchItems(String vehicleId) =>
      _watchItems(vehicleId);

  @override
  Stream<List<ServiceItem>> watchAllItems() => _watchItems(null);

  Stream<List<ServiceItem>> _watchItems(String? vehicleId) => _db.watchTables({
    _db.serviceItems,
    _db.serviceItemParts,
  }, () => _loadItems(vehicleId));

  Future<List<ServiceItem>> _loadItems(String? vehicleId) async {
    final q = _db.select(_db.serviceItems);
    if (vehicleId != null) q.where((i) => i.vehicleId.equals(vehicleId));
    q.orderBy([(t) => OrderingTerm.asc(CustomExpression<int>('rowid'))]);
    final rows = await q.get();
    final parts = await _db.select(_db.serviceItemParts).get();
    return [
      for (final r in rows)
        itemFromRow(r, parts.where((p) => p.itemId == r.id).toList()),
    ];
  }

  @override
  Future<void> upsertItem(ServiceItem i) => _db.transaction(() async {
    await _db
        .into(_db.serviceItems)
        .insertOnConflictUpdate(
          ServiceItemsCompanion.insert(
            id: i.id,
            vehicleId: i.vehicleId,
            name: i.name,
            spec: Value(i.spec),
            category: i.category,
            distanceIntervalMiles: Value(i.distanceIntervalMiles),
            timeIntervalDays: Value(i.timeInterval?.inDays),
            lastDoneMileage: i.lastDoneMileage,
            lastDoneDate: i.lastDoneDate,
            guideId: Value(i.guideId),
            sourceModId: Value(i.sourceModId),
          ),
        );
    await (_db.delete(
      _db.serviceItemParts,
    )..where((p) => p.itemId.equals(i.id))).go();
    for (final r in i.parts) {
      await _db
          .into(_db.serviceItemParts)
          .insert(
            ServiceItemPartsCompanion.insert(
              itemId: i.id,
              partId: r.partId,
              quantity: Value(r.quantity),
            ),
          );
    }
  });

  @override
  Future<void> deleteItem(String itemId) =>
      (_db.delete(_db.serviceItems)..where((i) => i.id.equals(itemId))).go();

  @override
  Stream<List<ServiceLogEntry>> watchLog(String vehicleId) {
    return _db.watchTables(
      {_db.serviceLogEntries, _db.serviceLogItems, _db.serviceLogReceipts},
      () async {
        final entries =
            await (_db.select(_db.serviceLogEntries)
                  ..where((e) => e.vehicleId.equals(vehicleId))
                  ..orderBy([
                    (e) => OrderingTerm.desc(e.date),
                    (e) => OrderingTerm.desc(e.mileage),
                  ]))
                .get();
        final items = await _db.select(_db.serviceLogItems).get();
        final receipts = await _db.select(_db.serviceLogReceipts).get();
        return [
          for (final e in entries)
            ServiceLogEntry(
              id: e.id,
              vehicleId: e.vehicleId,
              date: e.date,
              mileage: e.mileage,
              costCents: e.costCents,
              shop: e.shop,
              notes: e.notes,
              serviceItemIds: [
                for (final i in items.where((i) => i.entryId == e.id)) i.itemId,
              ],
              receiptPaths: [
                for (final r in receipts.where((r) => r.entryId == e.id))
                  r.path,
              ],
            ),
        ];
      },
    );
  }

  @override
  Future<List<Part>> logService(
    ServiceLogEntry entry,
  ) => _db.transaction(() async {
    final items = await _loadItems(entry.vehicleId);
    final shelf = await loadShelf(_db);
    final result = applyServiceLog(entry, items: items, shelf: shelf);

    await _db
        .into(_db.serviceLogEntries)
        .insertOnConflictUpdate(
          ServiceLogEntriesCompanion.insert(
            id: entry.id,
            vehicleId: entry.vehicleId,
            date: entry.date,
            mileage: entry.mileage,
            costCents: Value(entry.costCents),
            shop: Value(entry.shop),
            notes: Value(entry.notes),
          ),
        );
    await (_db.delete(
      _db.serviceLogItems,
    )..where((i) => i.entryId.equals(entry.id))).go();
    await (_db.delete(
      _db.serviceLogReceipts,
    )..where((r) => r.entryId.equals(entry.id))).go();
    for (final id in entry.serviceItemIds) {
      await _db
          .into(_db.serviceLogItems)
          .insert(
            ServiceLogItemsCompanion.insert(entryId: entry.id, itemId: id),
          );
    }
    for (final path in entry.receiptPaths) {
      await _db
          .into(_db.serviceLogReceipts)
          .insert(
            ServiceLogReceiptsCompanion.insert(entryId: entry.id, path: path),
          );
    }

    for (final id in entry.serviceItemIds) {
      final updated = result.items.where((i) => i.id == id);
      if (updated.isEmpty) continue;
      await (_db.update(_db.serviceItems)..where((i) => i.id.equals(id))).write(
        ServiceItemsCompanion(
          lastDoneMileage: Value(updated.first.lastDoneMileage),
          lastDoneDate: Value(updated.first.lastDoneDate),
        ),
      );
    }
    for (final p in result.shelf) {
      await (_db.update(_db.parts)..where((x) => x.id.equals(p.id))).write(
        PartsCompanion(quantity: Value(p.quantity)),
      );
    }
    return result.depleted;
  });
}
