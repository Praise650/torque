import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';

import 'test_db.dart';

void main() {
  final day = DateTime(2026, 10, 8);

  PartOrder order(String id, {String? partId = 'p1', int qty = 2, DateTime? on, OrderStatus status = OrderStatus.ordered}) =>
      PartOrder(id: id, partId: partId, partName: 'Oil filter', quantity: qty, orderedOn: on ?? day, status: status);

  late var env = openTestRepos();
  setUp(() => env = openTestRepos());
  tearDown(() => env.db.close());

  Future<void> shelf(int qty) =>
      env.repos.parts.upsert(Part(id: 'p1', name: 'Oil filter', quantity: qty));
  Future<int> shelfQty() async => (await env.repos.parts.watchAll().first).single.quantity;

  test('saves every field and lists newest first', () async {
    await env.repos.orders.upsert(PartOrder(
      id: 'a',
      partId: 'p1',
      partName: 'Oil filter',
      quantity: 3,
      unit: 'qt',
      vendor: 'RockAuto',
      priceCents: 2450,
      orderedOn: day,
      expectedOn: day.add(const Duration(days: 5)),
      status: OrderStatus.shipped,
      notes: 'Ground',
    ));
    await env.repos.orders.upsert(order('b', on: day.add(const Duration(days: 1))));

    final all = await env.repos.orders.watchAll().first;
    expect(all.map((o) => o.id), ['b', 'a']);
    final a = all.last;
    expect((a.partId, a.partName, a.quantity, a.unit, a.vendor, a.priceCents), ('p1', 'Oil filter', 3, 'qt', 'RockAuto', 2450));
    expect(a.expectedOn, day.add(const Duration(days: 5)));
    expect((a.status, a.notes), (OrderStatus.shipped, 'Ground'));
  });

  test('upsert replaces, delete removes', () async {
    await env.repos.orders.upsert(order('a'));
    await env.repos.orders.upsert(order('a', qty: 9));
    expect((await env.repos.orders.watchAll().first).single.quantity, 9);
    await env.repos.orders.delete('a');
    expect(await env.repos.orders.watchAll().first, isEmpty);
  });

  test('receive marks it received and adds the quantity to the shelf', () async {
    await shelf(1);
    await env.repos.orders.upsert(order('a', qty: 4));
    await env.repos.orders.receive('a', day);

    final o = (await env.repos.orders.watchAll().first).single;
    expect((o.status, o.receivedOn), (OrderStatus.received, day));
    expect(await shelfQty(), 5);
  });

  test('receiving twice, or a cancelled order, adds nothing', () async {
    await shelf(0);
    await env.repos.orders.upsert(order('a', qty: 2));
    await env.repos.orders.upsert(order('c', qty: 7, status: OrderStatus.cancelled));
    await env.repos.orders.receive('a', day);
    await env.repos.orders.receive('a', day);
    await env.repos.orders.receive('c', day);
    await env.repos.orders.receive('missing', day);
    expect(await shelfQty(), 2);
    final c = (await env.repos.orders.watchAll().first).firstWhere((o) => o.id == 'c');
    expect(c.status, OrderStatus.cancelled);
  });

  test('an order for something not on the shelf can still be received', () async {
    await env.repos.orders.upsert(order('a', partId: null));
    await env.repos.orders.receive('a', day);
    expect((await env.repos.orders.watchAll().first).single.status, OrderStatus.received);
  });

  test('an order outlives its part', () async {
    await shelf(1);
    await env.repos.orders.upsert(order('a'));
    await env.repos.parts.delete('p1');
    final o = (await env.repos.orders.watchAll().first).single;
    expect(o.partName, 'Oil filter');
    await env.repos.orders.receive('a', day); // part is gone: no error, nothing to add to
    expect((await env.repos.orders.watchAll().first).single.status, OrderStatus.received);
  });
}
