import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/domain.dart';
import '../domain/repositories.dart';

class OrdersState extends Equatable {
  const OrdersState({this.loaded = false, this.open = const [], this.done = const []});

  final bool loaded;

  /// Ordered or shipped, soonest expected first (no date last).
  final List<PartOrder> open;

  /// Received or cancelled, newest first.
  final List<PartOrder> done;

  int get openCount => open.length;

  /// Units still on the way for [partId].
  int onOrderFor(String partId) => open.where((o) => o.partId == partId).fold(0, (sum, o) => sum + o.quantity);

  /// The open order for [partId] that arrives first, if any.
  PartOrder? nextFor(String partId) => open.where((o) => o.partId == partId).firstOrNull;

  @override
  List<Object?> get props => [loaded, open, done];
}

/// Orders the user is tracking, and receiving them onto the shelf.
class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit({required OrderRepository orders}) : _orders = orders, super(const OrdersState()) {
    _sub = orders.watchAll().listen((all) => emit(split(all)));
  }

  final OrderRepository _orders;
  late final StreamSubscription<List<PartOrder>> _sub;

  static OrdersState split(List<PartOrder> all) {
    final open = [for (final o in all) if (o.isOpen) o];
    open.sort((a, b) {
      final x = a.expectedOn, y = b.expectedOn;
      if (x == null && y == null) return b.orderedOn.compareTo(a.orderedOn);
      if (x == null) return 1;
      if (y == null) return -1;
      return x.compareTo(y);
    });
    final done = [for (final o in all) if (!o.isOpen) o]
      ..sort((a, b) => (b.receivedOn ?? b.orderedOn).compareTo(a.receivedOn ?? a.orderedOn));
    return OrdersState(loaded: true, open: open, done: done);
  }

  Future<void> save(PartOrder order) => _orders.upsert(order);
  Future<void> remove(String orderId) => _orders.delete(orderId);

  /// Marks it received and adds the quantity to the shelf.
  Future<void> receive(String orderId, {DateTime? at}) => _orders.receive(orderId, at ?? DateTime.now());

  Future<void> cancel(String orderId) async {
    final order = [...state.open, ...state.done].where((o) => o.id == orderId).firstOrNull;
    if (order == null || !order.isOpen) return;
    await _orders.upsert(order.copyWith(status: OrderStatus.cancelled));
  }

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }
}
