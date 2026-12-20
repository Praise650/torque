import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/repositories.dart';
import '../../domain/domain.dart';
import '../../state/garage_cubit.dart';
import '../../state/orders_cubit.dart';
import '../../state/parts_cubit.dart';
import '../../state/user_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_card.dart';
import '../../widgets/torque_segmented.dart';
import '../../widgets/torque_tag.dart';
import '../guide/guide_page.dart';
import 'order_editor.dart';
import 'part_editor.dart';
import 'parts_view_model.dart';
import '../../widgets/torque_icon.dart';

/// Parts & DIY: connects the cubits (and guide lookups) to [PartsView].
class PartsScreen extends StatefulWidget {
  const PartsScreen({super.key});

  @override
  State<PartsScreen> createState() => _PartsScreenState();
}

class _PartsScreenState extends State<PartsScreen> {
  String? _vehicleFilter;

  @override
  Widget build(BuildContext context) {
    final garage = context.watch<GarageCubit>().state;
    final parts = context.watch<PartsCubit>().state;
    final user = context.watch<UserCubit>().state;
    final orders = context.watch<OrdersCubit>().state;

    if (!garage.loaded || !parts.loaded) return const SizedBox.shrink();

    // A removed vehicle can't stay selected as a filter.
    final filter = garage.vehicles.any((v) => v.id == _vehicleFilter)
        ? _vehicleFilter
        : null;

    final guideRepo = context.read<Repositories>().guides;
    return StreamBuilder<List<Guide>>(
      stream: guideRepo.watchAll(),
      builder: (context, snap) => StreamBuilder<Set<String>>(
        stream: guideRepo.watchSavedIds(),
        builder: (context, saved) => PartsView(
        model: PartsViewModel.from(
          parts: parts,
          garage: garage,
          user: user,
          guides: snap.data ?? const [],
          savedGuideIds: saved.data ?? const {},
          orders: orders,
          vehicleFilter: filter,
        ),
        onFilter: (id) => setState(() => _vehicleFilter = id),
        onAdd: () => showPartEditor(context),
        onAddOrder: () => showOrderEditor(context),
        onOrder: (partId, shortBy) {
          final part = parts.shelf.where((p) => p.id == partId).firstOrNull;
          if (part != null) showOrderEditor(context, part: part, quantity: shortBy);
        },
        onOpenOrder: (id) {
          final order = [...orders.open, ...orders.done].where((o) => o.id == id).firstOrNull;
          if (order != null) showOrderEditor(context, order: order);
        },
        onReceiveOrder: (id) => context.read<OrdersCubit>().receive(id),
        onOpenGuide: (id) => showGuide(context, id),
        onOpenPart: (id) {
          final part = parts.shelf.where((p) => p.id == id).firstOrNull;
          if (part != null) showPartEditor(context, part: part);
        },
      ),
      ),
    );
  }
}

class PartsView extends StatefulWidget {
  const PartsView({
    super.key,
    required this.model,
    this.initialTab = PartsTab.shelf,
    this.onFilter,
    this.onAdd,
    this.onOpenPart,
    this.onOrder,
    this.onAddOrder,
    this.onOpenOrder,
    this.onReceiveOrder,
    this.onOpenGuide,
  });

  final PartsViewModel model;
  final PartsTab initialTab;
  final ValueChanged<String?>? onFilter;
  final VoidCallback? onAdd;
  final ValueChanged<String>? onOpenPart;
  /// "Order" on a restock row: the part id and how many it is short by.
  final void Function(String partId, int shortBy)? onOrder;
  final VoidCallback? onAddOrder;
  final ValueChanged<String>? onOpenOrder;
  final ValueChanged<String>? onReceiveOrder;
  final ValueChanged<String>? onOpenGuide;

  @override
  State<PartsView> createState() => _PartsViewState();
}

class _PartsViewState extends State<PartsView> {
  late PartsTab _tab = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    final m = widget.model;
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        TorqueSpace.screenX,
        8,
        TorqueSpace.screenX,
        24,
      ),
      children: [
        Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text('Parts & DIY', style: TorqueText.heading(30)),
              ),
            ),
            TorqueIconButton(
              icon: TorqueIcons.plus,
              primary: true,
              onPressed: _tab == PartsTab.orders ? widget.onAddOrder : widget.onAdd,
              tooltip: _tab == PartsTab.orders ? 'Add order' : 'Add part',
            ),
          ],
        ),
        const SizedBox(height: TorqueSpace.blockGap),
        Align(
          alignment: Alignment.centerLeft,
          child: TorqueSegmented<PartsTab>(
            expand: false,
            options: {
              PartsTab.shelf: 'Shelf · ${m.shelfCount}',
              PartsTab.guides: 'Guides',
              PartsTab.orders: m.openOrders.isEmpty ? 'Orders' : 'Orders · ${m.openOrders.length}',
            },
            value: _tab,
            onChanged: (t) => setState(() => _tab = t),
          ),
        ),
        if (m.chips.length > 2) ...[
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final c in m.chips) ...[
                  _Chip(
                    label: c.label,
                    selected: c.selected,
                    onTap: () => widget.onFilter?.call(c.vehicleId),
                  ),
                  const SizedBox(width: 6),
                ],
              ],
            ),
          ),
        ],
        const SizedBox(height: TorqueSpace.blockGap),
        ...switch (_tab) {
          PartsTab.shelf => _shelf(m),
          PartsTab.guides => _guides(m),
          PartsTab.orders => _orders(m),
        },
      ],
    );
  }

  List<Widget> _shelf(PartsViewModel m) {
    if (m.shelfEmpty && m.reserved.isEmpty) {
      return const [
        _Empty(
          'Your shelf is empty. Add the parts and fluids you keep on hand.',
        ),
      ];
    }
    return [
      if (m.restock.isNotEmpty) ...[
        SectionLabel('Needs restock · ${m.restock.length}', urgent: true),
        const SizedBox(height: 10),
        for (final r in m.restock)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _RestockTile(
              row: r,
              onTap: () => widget.onOpenPart?.call(r.partId),
              onOrder: widget.onOrder == null
                  ? null
                  : () => widget.onOrder!(r.partId, r.shortBy),
            ),
          ),
        const SizedBox(height: 6),
      ],
      for (final g in m.reserved) ...[
        SectionLabel(g.title),
        const SizedBox(height: 10),
        TorqueCard(
          radius: TorqueRadius.lg,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Column(
            children: [
              for (final (i, r) in g.rows.indexed)
                _PartRow(
                  quantity: r.quantity,
                  title: r.title,
                  detail: r.detail,
                  mono: r.detailMono,
                  trailing: r.short
                      ? const TorqueTag('Short', kind: TorqueTagKind.accent)
                      : const TorqueTag('OK', kind: TorqueTagKind.accent2),
                  divider: i < g.rows.length - 1,
                  onTap: () => widget.onOpenPart?.call(r.partId),
                ),
            ],
          ),
        ),
        const SizedBox(height: TorqueSpace.blockGap),
      ],
      if (m.other.isNotEmpty) ...[
        const SectionLabel('On the shelf'),
        const SizedBox(height: 10),
        TorqueCard(
          radius: TorqueRadius.lg,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Column(
            children: [
              for (final (i, r) in m.other.indexed)
                _PartRow(
                  quantity: r.quantity,
                  title: r.title,
                  detail: r.partNumber,
                  mono: true,
                  divider: i < m.other.length - 1,
                  onTap: () => widget.onOpenPart?.call(r.partId),
                ),
            ],
          ),
        ),
        const SizedBox(height: TorqueSpace.blockGap),
      ],
      if (m.guides.isNotEmpty) ...[
        const SectionLabel('Guides for this car'),
        const SizedBox(height: 10),
        _GuideCard(
          data: m.guides.first,
          onTap: () => widget.onOpenGuide?.call(m.guides.first.id),
        ),
      ],
    ];
  }

  List<Widget> _orders(PartsViewModel m) {
    if (m.openOrders.isEmpty && m.pastOrders.isEmpty) {
      return const [
        _Empty(
          'No orders yet. Tap Order on a part that needs restocking, or + to track something you bought.',
        ),
      ];
    }
    Widget card(List<OrderRowData> rows) => TorqueCard(
      radius: TorqueRadius.lg,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Column(
        children: [
          for (final (i, r) in rows.indexed)
            _PartRow(
              quantity: r.quantity,
              title: r.title,
              detail: r.detail,
              divider: i < rows.length - 1,
              trailing: r.open
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (r.late) ...[
                          const TorqueTag('Late', kind: TorqueTagKind.accent),
                          const SizedBox(width: 6),
                        ],
                        TorqueButton(
                          label: 'Received',
                          kind: TorqueButtonKind.secondary,
                          height: 40,
                          fontSize: 13,
                          onPressed: () => widget.onReceiveOrder?.call(r.id),
                        ),
                      ],
                    )
                  : TorqueTag(r.statusLabel),
              onTap: () => widget.onOpenOrder?.call(r.id),
            ),
        ],
      ),
    );
    return [
      if (m.openOrders.isNotEmpty) ...[
        SectionLabel('On the way · ${m.openOrders.length}'),
        const SizedBox(height: 10),
        card(m.openOrders),
        const SizedBox(height: TorqueSpace.blockGap),
      ],
      if (m.pastOrders.isNotEmpty) ...[
        const SectionLabel('History'),
        const SizedBox(height: 10),
        card(m.pastOrders),
      ],
    ];
  }

  List<Widget> _guides(PartsViewModel m) {
    if (m.guides.isEmpty) {
      return const [_Empty('No DIY guides for this car yet.')];
    }
    final saved = m.savedGuides;
    final others = [for (final g in m.guides) if (!g.saved) g];
    Widget card(GuideCardData g) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: _GuideCard(data: g, onTap: () => widget.onOpenGuide?.call(g.id)),
    );
    return [
      if (saved.isNotEmpty) ...[
        SectionLabel('Saved · ${saved.length}'),
        const SizedBox(height: 10),
        for (final g in saved) card(g),
        if (others.isNotEmpty) ...[
          const SizedBox(height: 6),
          const SectionLabel('All guides'),
          const SizedBox(height: 10),
        ],
      ],
      for (final g in others) card(g),
    ];
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.selected, this.onTap});

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    label: label,
    excludeSemantics: true,
    child: Material(
      color: selected ? TorqueColors.text : TorqueColors.neutral100,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Text(
            label,
            style: TorqueText.body(
              13,
              weight: FontWeight.w600,
              color: selected ? TorqueColors.bg : TorqueColors.neutral800,
              height: 1.3,
            ),
          ),
        ),
      ),
    ),
  );
}

class _QuantityCircle extends StatelessWidget {
  const _QuantityCircle(this.quantity, {this.restock = false});

  final int quantity;
  final bool restock;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Quantity $quantity',
    excludeSemantics: true,
    child: Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: restock ? TorqueColors.accent200 : TorqueColors.accent2_200,
        shape: BoxShape.circle,
      ),
      child: Text(
        '$quantity',
        style: TorqueText.body(
          13,
          weight: FontWeight.w700,
          color: restock ? TorqueColors.accent900 : TorqueColors.accent2_900,
          height: 1.2,
        ),
      ),
    ),
  );
}

class _RestockTile extends StatelessWidget {
  const _RestockTile({required this.row, this.onTap, this.onOrder});

  final RestockRow row;
  final VoidCallback? onTap;
  final VoidCallback? onOrder;

  @override
  Widget build(BuildContext context) => TorqueCard(
    color: TorqueColors.accent100,
    borderColor: TorqueColors.accent300,
    radius: TorqueRadius.row,
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    onTap: onTap,
    child: Row(
      children: [
        _QuantityCircle(row.quantity, restock: true),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                row.title,
                style: TorqueText.body(
                  14,
                  weight: FontWeight.w700,
                  height: 1.3,
                ),
              ),
              Text(
                row.onOrderNote ?? row.subtitle,
                style: TorqueText.body(
                  12,
                  color: TorqueColors.accent800,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
        if (row.onOrderNote != null) ...[
          const SizedBox(width: 8),
          const TorqueTag('On order', kind: TorqueTagKind.accent2),
        ] else if (onOrder != null) ...[
          const SizedBox(width: 8),
          TorqueButton(
            label: 'Order',
            height: 36,
            fontSize: 13,
            onPressed: onOrder,
          ),
        ],
      ],
    ),
  );
}

class _PartRow extends StatelessWidget {
  const _PartRow({
    required this.quantity,
    required this.title,
    this.detail,
    this.mono = false,
    this.trailing,
    this.divider = false,
    this.onTap,
  });

  final int quantity;
  final String title;
  final String? detail;
  final bool mono;
  final Widget? trailing;
  final bool divider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: divider
              ? Border(bottom: BorderSide(color: TorqueColors.divider))
              : null,
        ),
        child: Row(
          children: [
            _QuantityCircle(quantity, restock: quantity == 0),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TorqueText.body(
                      14,
                      weight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  if (detail != null)
                    Text(
                      detail!,
                      style: TorqueText.body(
                        12,
                        color: TorqueColors.neutral700,
                        height: 1.3,
                      ).copyWith(fontFamily: mono ? 'monospace' : null),
                    ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({required this.data, this.onTap});

  final GuideCardData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => TorqueCard(
    radius: TorqueRadius.lg,
    padding: const EdgeInsets.all(12),
    onTap: onTap,
    child: Row(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: const BoxDecoration(
            color: TorqueColors.neutral200,
            shape: BoxShape.circle,
          ),
          child: const TorqueIcon(
            TorqueIcons.bookOpen,
            size: 28,
            color: TorqueColors.neutral700,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.title,
                style: TorqueText.body(
                  14,
                  weight: FontWeight.w700,
                  height: 1.3,
                ),
              ),
              Text(
                data.meta,
                style: TorqueText.body(
                  12,
                  color: TorqueColors.neutral700,
                  height: 1.3,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  data.partsLine,
                  style: TorqueText.body(
                    12,
                    weight: FontWeight.w600,
                    color: data.partsOk
                        ? TorqueColors.accent2_800
                        : TorqueColors.accent700,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (data.saved) ...[
          Semantics(
            label: 'Saved',
            child: const TorqueIcon(
              TorqueIcons.bookmarkFilled,
              size: 16,
              color: TorqueColors.accent700,
            ),
          ),
          const SizedBox(width: 8),
        ],
        const TorqueIcon(
          TorqueIcons.chevronRight,
          size: 18,
          color: TorqueColors.neutral700,
        ),
      ],
    ),
  );
}

class _Empty extends StatelessWidget {
  const _Empty(this.message);

  final String message;

  @override
  Widget build(BuildContext context) => TorqueCard(
    color: TorqueColors.neutral100,
    radius: TorqueRadius.row,
    padding: const EdgeInsets.all(16),
    child: Text(
      message,
      style: TorqueText.body(13, color: TorqueColors.neutral700),
    ),
  );
}
