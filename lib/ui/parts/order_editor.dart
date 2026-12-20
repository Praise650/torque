import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/domain.dart';
import '../../state/orders_cubit.dart';
import '../../state/parts_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../format.dart';
import 'part_editor.dart' show ChoicePill, QuantityStepper;

/// Track a new order, or edit one. Pass [part] to start from a shelf part (the
/// Order button on a restock row), and [quantity] to suggest how many.
Future<void> showOrderEditor(
  BuildContext context, {
  PartOrder? order,
  Part? part,
  int? quantity,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: TorqueColors.bg,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(TorqueRadius.hero)),
  ),
  builder: (_) => OrderEditor(order: order, part: part, quantity: quantity),
);

class OrderEditor extends StatefulWidget {
  const OrderEditor({super.key, this.order, this.part, this.quantity, this.now = DateTime.now});

  final PartOrder? order;
  final Part? part;
  final int? quantity;
  final DateTime Function() now;

  @override
  State<OrderEditor> createState() => _OrderEditorState();
}

class _OrderEditorState extends State<OrderEditor> {
  late final _name = TextEditingController(text: widget.order?.partName ?? widget.part?.name);
  late final _unit = TextEditingController(text: widget.order?.unit ?? widget.part?.unit ?? 'ea');
  late final _vendor = TextEditingController(text: widget.order?.vendor);
  late final _price = TextEditingController(
    text: widget.order?.priceCents == null ? '' : (widget.order!.priceCents! / 100).toStringAsFixed(2),
  );
  late String? _partId = widget.order?.partId ?? widget.part?.id;
  late int _quantity = widget.order?.quantity ?? widget.quantity ?? 1;
  late DateTime? _expected = widget.order?.expectedOn;
  late OrderStatus _status = widget.order?.status ?? OrderStatus.ordered;
  String? _error;

  bool get _editing => widget.order != null;

  /// A received or cancelled order is history: its details are read-only.
  bool get _locked => _editing && !widget.order!.isOpen;

  @override
  void dispose() {
    _name.dispose();
    _unit.dispose();
    _vendor.dispose();
    _price.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shelf = context.watch<PartsCubit>().state.shelf;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(TorqueSpace.screenX, 20, TorqueSpace.screenX, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              header: true,
              child: Text(_editing ? 'Edit order' : 'Track an order', style: TorqueText.heading(26)),
            ),
            if (_locked) ...[
              const SizedBox(height: 6),
              Text(
                widget.order!.status == OrderStatus.received
                    ? 'Received. It was added to your shelf.'
                    : 'Cancelled.',
                style: TorqueText.body(13, color: TorqueColors.neutral700),
              ),
            ],
            const SizedBox(height: 14),
            if (shelf.isNotEmpty && !_locked) ...[
              Text('RESTOCKS', style: TorqueText.label()),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  ChoicePill(
                    label: 'Not on my shelf',
                    selected: _partId == null,
                    onTap: () => setState(() => _partId = null),
                  ),
                  for (final p in shelf)
                    ChoicePill(label: p.name, selected: _partId == p.id, onTap: () => _pickPart(p)),
                ],
              ),
              const SizedBox(height: 14),
            ],
            TextField(
              controller: _name,
              enabled: !_locked,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(labelText: 'Item'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                if (_locked)
                  Text('$_quantity', style: TorqueText.body(17, weight: FontWeight.w700))
                else
                  QuantityStepper(value: _quantity, min: 1, onChanged: (q) => setState(() => _quantity = q)),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _unit,
                    enabled: !_locked,
                    decoration: const InputDecoration(labelText: 'Unit (ea, qt, L)'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _vendor,
              enabled: !_locked,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Where from (optional)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _price,
              enabled: !_locked,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Total price (optional)', prefixText: '\$ '),
            ),
            if (!_locked) ...[
              const SizedBox(height: 14),
              Text('EXPECTED', style: TorqueText.label()),
              const SizedBox(height: 8),
              Row(
                children: [
                  TorqueButton(
                    label: _expected == null ? 'Pick a date' : formatDate(_expected!),
                    kind: TorqueButtonKind.secondary,
                    height: 44,
                    fontSize: 14,
                    onPressed: _pickDate,
                  ),
                  if (_expected != null) ...[
                    const SizedBox(width: 8),
                    TorqueButton(
                      label: 'Clear',
                      kind: TorqueButtonKind.ghost,
                      height: 44,
                      fontSize: 14,
                      onPressed: () => setState(() => _expected = null),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 14),
              Text('STATUS', style: TorqueText.label()),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  ChoicePill(
                    label: 'Ordered',
                    selected: _status == OrderStatus.ordered,
                    onTap: () => setState(() => _status = OrderStatus.ordered),
                  ),
                  ChoicePill(
                    label: 'Shipped',
                    selected: _status == OrderStatus.shipped,
                    onTap: () => setState(() => _status = OrderStatus.shipped),
                  ),
                ],
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: 10),
              Text(_error!, style: TorqueText.body(13, weight: FontWeight.w600, color: TorqueColors.accent700)),
            ],
            const SizedBox(height: 18),
            if (!_locked)
              TorqueButton(
                label: _editing ? 'Save' : 'Track order',
                height: 50,
                fontSize: 16,
                expand: true,
                onPressed: _save,
              ),
            if (_editing) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TorqueButton(
                      label: 'Delete',
                      kind: TorqueButtonKind.secondary,
                      height: 46,
                      expand: true,
                      onPressed: _confirmDelete,
                    ),
                  ),
                  if (widget.order!.isOpen) ...[
                    const SizedBox(width: 8),
                    Expanded(
                      child: TorqueButton(
                        label: 'Received',
                        kind: TorqueButtonKind.secondary,
                        height: 46,
                        expand: true,
                        onPressed: _receive,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TorqueButton(
                        label: 'Cancel order',
                        kind: TorqueButtonKind.secondary,
                        height: 46,
                        expand: true,
                        onPressed: _cancel,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _pickPart(Part p) => setState(() {
    _partId = p.id;
    _name.text = p.name;
    _unit.text = p.unit;
  });

  Future<void> _pickDate() async {
    final now = widget.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _expected ?? now.add(const Duration(days: 3)),
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) setState(() => _expected = picked);
  }

  Future<void> _save() async {
    final name = _name.text.trim();
    if (name.isEmpty) return setState(() => _error = 'Say what you ordered.');
    int? cents;
    if (_price.text.trim().isNotEmpty) {
      cents = parseCostCents(_price.text);
      if (cents == null) return setState(() => _error = 'Enter the price like 24 or 24.50.');
    }
    final vendor = _vendor.text.trim();
    final unit = _unit.text.trim();
    final navigator = Navigator.of(context);
    await context.read<OrdersCubit>().save(
      PartOrder(
        id: widget.order?.id ?? 'order-${DateTime.now().microsecondsSinceEpoch}',
        partId: _partId,
        partName: name,
        quantity: _quantity,
        unit: unit.isEmpty ? 'ea' : unit,
        vendor: vendor.isEmpty ? null : vendor,
        priceCents: cents,
        orderedOn: widget.order?.orderedOn ?? widget.now(),
        expectedOn: _expected,
        status: _status,
      ),
    );
    navigator.pop();
  }

  Future<void> _receive() async {
    final navigator = Navigator.of(context);
    await context.read<OrdersCubit>().receive(widget.order!.id, at: widget.now());
    navigator.pop();
  }

  Future<void> _cancel() async {
    final navigator = Navigator.of(context);
    await context.read<OrdersCubit>().cancel(widget.order!.id);
    navigator.pop();
  }

  Future<void> _confirmDelete() async {
    final cubit = context.read<OrdersCubit>();
    final navigator = Navigator.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete this order for ${widget.order!.partName}?'),
        content: const Text('It is removed from your history. Nothing on your shelf changes.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Keep')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok != true) return;
    await cubit.remove(widget.order!.id);
    navigator.pop();
  }
}
