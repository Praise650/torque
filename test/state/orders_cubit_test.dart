import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/state/orders_cubit.dart';

import '../fakes/in_memory_repositories.dart';

void main() {
  final day = DateTime(2026, 10, 8);

  PartOrder order(String id, {String? partId, int qty = 1, DateTime? due, OrderStatus status = OrderStatus.ordered, DateTime? on}) =>
      PartOrder(id: id, partId: partId, partName: id, quantity: qty, orderedOn: on ?? day, expectedOn: due, status: status);

  group('split', () {
    test('open orders by expected date, undated last; history newest first', () {
      final state = OrdersCubit.split([
        order('later', due: day.add(const Duration(days: 9))),
        order('undated'),
        order('soon', due: day.add(const Duration(days: 2)), status: OrderStatus.shipped),
        order('old', status: OrderStatus.received, on: day.subtract(const Duration(days: 30))),
        order('new', status: OrderStatus.cancelled, on: day),
      ]);
      expect(state.open.map((o) => o.id), ['soon', 'later', 'undated']);
      expect(state.done.map((o) => o.id), ['new', 'old']);
    });

    test('onOrderFor adds up units still on the way for a part', () {
      final state = OrdersCubit.split([
        order('a', partId: 'p', qty: 2),
        order('b', partId: 'p', qty: 3, due: day),
        order('c', partId: 'p', qty: 10, status: OrderStatus.received),
        order('d', partId: 'other', qty: 5),
      ]);
      expect(state.onOrderFor('p'), 5);
      expect(state.nextFor('p')!.id, 'b');
      expect(state.onOrderFor('none'), 0);
    });
  });

  test('isLate only for open orders past their date', () {
    final today = DateTime(2026, 10, 8, 15);
    expect(order('a', due: DateTime(2026, 10, 7)).isLate(today), isTrue);
    expect(order('a', due: DateTime(2026, 10, 8)).isLate(today), isFalse); // due today is not late
    expect(order('a').isLate(today), isFalse);
    expect(order('a', due: DateTime(2026, 10, 1), status: OrderStatus.received).isLate(today), isFalse);
  });

  test('receive puts the order on the shelf; cancel does not', () async {
    final repos = InMemoryRepositories(SampleData());
    final cubit = OrdersCubit(orders: repos.orders);
    await repos.orders.upsert(order('a', partId: 'p-oil-filter', qty: 3));
    await repos.orders.upsert(order('b', partId: 'p-oil-filter', qty: 8));
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state.open.map((o) => o.id).toSet(), {'a', 'b'});

    final before = (await repos.parts.watchAll().first).firstWhere((p) => p.id == 'p-oil-filter').quantity;
    await cubit.receive('a', at: day);
    await cubit.cancel('b');
    await Future<void>.delayed(Duration.zero);

    final after = (await repos.parts.watchAll().first).firstWhere((p) => p.id == 'p-oil-filter').quantity;
    expect(after, before + 3);
    expect(cubit.state.open, isEmpty);
    expect(cubit.state.done.map((o) => o.status).toSet(), {OrderStatus.received, OrderStatus.cancelled});
    await cubit.close();
  });
}
