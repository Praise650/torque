import 'package:drift/drift.dart';

import '../../domain/domain.dart';
import '../../domain/repositories.dart';
import '../db/app_database.dart';

PartOrder _fromRow(PartOrderRow r) => PartOrder(
  id: r.id,
  partId: r.partId,
  partName: r.partName,
  quantity: r.quantity,
  unit: r.unit,
  vendor: r.vendor,
  priceCents: r.priceCents,
  orderedOn: r.orderedOn,
  expectedOn: r.expectedOn,
  receivedOn: r.receivedOn,
  status: OrderStatus.values.asNameMap()[r.status] ?? OrderStatus.ordered,
  notes: r.notes,
);

PartOrdersCompanion _toCompanion(PartOrder o) => PartOrdersCompanion.insert(
  id: o.id,
  partId: Value(o.partId),
  partName: o.partName,
  quantity: o.quantity,
  unit: Value(o.unit),
  vendor: Value(o.vendor),
  priceCents: Value(o.priceCents),
  orderedOn: o.orderedOn,
  expectedOn: Value(o.expectedOn),
  receivedOn: Value(o.receivedOn),
  status: o.status.name,
  notes: Value(o.notes),
);

class DriftOrderRepository implements OrderRepository {
  DriftOrderRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<PartOrder>> watchAll() => _db.watchTables({_db.partOrders}, () async {
    final rows =
        await (_db.select(_db.partOrders)..orderBy([
              (t) => OrderingTerm.desc(t.orderedOn),
              (t) => OrderingTerm.desc(CustomExpression<int>('rowid')),
            ]))
            .get();
    return [for (final r in rows) _fromRow(r)];
  });

  @override
  Future<void> upsert(PartOrder order) =>
      _db.into(_db.partOrders).insertOnConflictUpdate(_toCompanion(order));

  @override
  Future<void> delete(String orderId) =>
      (_db.delete(_db.partOrders)..where((o) => o.id.equals(orderId))).go();

  @override
  Future<void> receive(String orderId, DateTime at) => _db.transaction(() async {
    final row = await (_db.select(_db.partOrders)..where((o) => o.id.equals(orderId))).getSingleOrNull();
    if (row == null) return;
    final order = _fromRow(row);
    if (!order.isOpen) return;
    await (_db.update(_db.partOrders)..where((o) => o.id.equals(orderId))).write(
      PartOrdersCompanion(
        status: Value(OrderStatus.received.name),
        receivedOn: Value(at),
      ),
    );
    final partId = order.partId;
    if (partId == null) return;
    await _db.customUpdate(
      'UPDATE parts SET quantity = quantity + ? WHERE id = ?',
      variables: [Variable.withInt(order.quantity), Variable.withString(partId)],
      updates: {_db.parts},
    );
  });
}
