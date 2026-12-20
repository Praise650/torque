import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/state/orders_cubit.dart';
import 'package:torque/state/parts_cubit.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/parts/parts_screen.dart';
import 'package:torque/ui/parts/parts_view_model.dart';
import 'package:torque/state/garage_cubit.dart';
import 'package:torque/state/user_cubit.dart';

import '../fakes/in_memory_repositories.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  group('view model', () {
    final today = DateTime(2026, 10, 8, 10);

    PartOrder order(String id, {String? partId, DateTime? due, OrderStatus status = OrderStatus.ordered, String? vendor, int? cents}) =>
        PartOrder(
          id: id,
          partId: partId,
          partName: 'Oil filter',
          quantity: 2,
          vendor: vendor,
          priceCents: cents,
          orderedOn: DateTime(2026, 10, 1),
          expectedOn: due,
          receivedOn: status == OrderStatus.received ? DateTime(2026, 10, 6) : null,
          status: status,
        );

    PartsViewModel model(List<PartOrder> orders, {String? filter}) => PartsViewModel.from(
          parts: PartsState(
            loaded: true,
            shelf: data.parts,
            vehicles: data.vehicles,
            entries: const [],
          ),
          garage: GarageState(loaded: true, vehicles: data.vehicles, selectedId: data.vehicles.first.id),
          user: UserState(loaded: true, user: data.user),
          orders: OrdersCubit.split(orders),
          now: today,
          vehicleFilter: filter,
        );

    test('rows say what, from where, for how much and when', () {
      final m = model([
        order('a', due: DateTime(2026, 10, 12), vendor: 'RockAuto', cents: 1250),
        order('b', due: DateTime(2026, 10, 5), status: OrderStatus.shipped),
        order('c', status: OrderStatus.received),
      ]);
      expect(m.openOrders.map((r) => r.id), ['b', 'a']); // soonest due first
      final a = m.openOrders.last;
      expect(a.detail, 'RockAuto · \$12.50 · due Oct 12, 2026');
      expect(a.statusLabel, 'Ordered');
      final b = m.openOrders.first;
      expect((b.late, b.statusLabel, b.detail), (true, 'Late', 'was due Oct 5, 2026'));
      expect(m.pastOrders.single.detail, 'received Oct 6, 2026');
      expect(m.pastOrders.single.open, isFalse);
    });

    test('the vehicle filter hides orders for parts that do not fit', () {
      final ioniqOnly = data.parts.firstWhere((p) => p.compatibleVehicleIds.length == 1 && p.compatibleVehicleIds.first == 'v-ioniq5');
      final mx5Only = data.vehicles.firstWhere((v) => v.id != 'v-ioniq5').id;
      final m = model([order('a', partId: ioniqOnly.id), order('b')], filter: mx5Only);
      expect(m.openOrders.map((r) => r.id), ['b']); // 'b' is not tied to a part, so it stays
    });
  });

  Widget app(InMemoryRepositories repos) => AppScope(
        repositories: repos,
        child: MaterialApp(
          theme: buildTorqueTheme(),
          home: const AppShell(pages: {ShellTab.parts: PartsScreen()}),
        ),
      );

  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
  }

  late InMemoryRepositories repos;

  Future<void> openParts(WidgetTester t) async {
    t.view.physicalSize = const Size(390, 2400);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    repos = InMemoryRepositories(data);
    await t.pumpWidget(app(repos));
    await settle(t);
    await t.tap(find.text('Parts & DIY').last);
    await settle(t);
  }

  // Read cubit state directly: awaiting a stream under the widget tester's fake
  // clock never completes.
  int shelfQty(WidgetTester t, String id) =>
      t.element(find.byType(PartsScreen)).read<PartsCubit>().state.shelf.firstWhere((p) => p.id == id).quantity;
  OrdersState ordersState(WidgetTester t) => t.element(find.byType(PartsScreen)).read<OrdersCubit>().state;

  testWidgets('Order on a restock row tracks an order and the row says it is on its way', (t) async {
    await openParts(t);
    expect(find.text('Order'), findsOneWidget);

    await t.tap(find.text('Order'));
    await t.pumpAndSettle();
    expect(find.text('Track an order'), findsOneWidget);
    // Started from the part, and for the amount the service is short by.
    expect(find.widgetWithText(TextField, 'Oil filter'), findsOneWidget);
    expect(find.descendant(of: find.byType(BottomSheet), matching: find.text('1')), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Where from (optional)'), 'RockAuto');
    await t.enterText(find.widgetWithText(TextField, 'Total price (optional)'), '12.50');
    await t.tap(find.text('Track order'));
    await t.pumpAndSettle();

    expect(find.text('Track an order'), findsNothing);
    expect(find.text('On order'), findsWidgets); // tag; the Order button is gone
    expect(find.text('Order'), findsNothing);
    expect(find.text('Orders · 1'), findsOneWidget);

    await t.tap(find.text('Orders · 1'));
    await settle(t);
    expect(find.text('Oil filter'), findsOneWidget);
    expect(find.textContaining('RockAuto · \$12.50'), findsOneWidget);
    expect(find.text('ON THE WAY · 1'), findsOneWidget);
  });

  testWidgets('Received adds the order to the shelf and moves it to history', (t) async {
    await openParts(t);
    expect(shelfQty(t, 'p-oil-filter'), 0);
    await t.tap(find.text('Order'));
    await t.pumpAndSettle();
    await t.tap(find.text('Track order'));
    await t.pumpAndSettle();

    await t.tap(find.text('Orders · 1'));
    await settle(t);
    await t.tap(find.text('Received'));
    await settle(t);

    expect(shelfQty(t, 'p-oil-filter'), 1);
    expect(find.text('ON THE WAY · 1'), findsNothing);
    expect(find.text('HISTORY'), findsOneWidget);
    expect(find.text('Orders'), findsOneWidget); // nothing open: no count
  });

  testWidgets('the Orders tab starts empty, and + there adds an order', (t) async {
    await openParts(t);
    await t.tap(find.text('Orders'));
    await settle(t);
    expect(find.textContaining('No orders yet'), findsOneWidget);

    await t.tap(find.byTooltip('Add order'));
    await t.pumpAndSettle();
    expect(find.text('Track an order'), findsOneWidget);

    await t.tap(find.text('Track order')); // no name yet
    await t.pump();
    expect(find.text('Say what you ordered.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Item'), 'Wiper blades');
    await t.enterText(find.widgetWithText(TextField, 'Total price (optional)'), 'abc');
    await t.tap(find.text('Track order'));
    await t.pump();
    expect(find.text('Enter the price like 24 or 24.50.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Total price (optional)'), '24');
    await t.tap(find.text('Track order'));
    await t.pumpAndSettle();
    expect(find.text('Wiper blades'), findsOneWidget);
    expect(ordersState(t).open.single.priceCents, 2400);
  });

  testWidgets('an order can be cancelled or deleted from its sheet', (t) async {
    await openParts(t);
    await t.tap(find.text('Order'));
    await t.pumpAndSettle();
    await t.tap(find.text('Track order'));
    await t.pumpAndSettle();
    await t.tap(find.text('Orders · 1'));
    await settle(t);

    await t.tap(find.text('Oil filter'));
    await t.pumpAndSettle();
    expect(find.text('Edit order'), findsOneWidget);
    await t.tap(find.text('Cancel order'));
    await t.pumpAndSettle();
    expect(shelfQty(t, 'p-oil-filter'), 0); // cancelling never touches the shelf
    expect(find.text('Cancelled'), findsOneWidget);

    await t.tap(find.text('Oil filter'));
    await t.pumpAndSettle();
    expect(find.text('Cancelled.'), findsOneWidget); // history is read-only
    expect(find.text('Save'), findsNothing);
    await t.tap(find.text('Delete'));
    await t.pumpAndSettle();
    await t.tap(find.text('Delete').last);
    await t.pumpAndSettle();
    expect(ordersState(t).open + ordersState(t).done, isEmpty);
  });
}
