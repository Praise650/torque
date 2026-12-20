import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/domain.dart';
import '../../state/garage_cubit.dart';
import '../../state/parts_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_icon.dart';

/// Add a part (no [part]) or edit/delete an existing one.
Future<void> showPartEditor(BuildContext context, {Part? part}) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: TorqueColors.bg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(TorqueRadius.hero)),
      ),
      builder: (_) => PartEditor(part: part),
    );

class PartEditor extends StatefulWidget {
  const PartEditor({super.key, this.part});

  final Part? part;

  @override
  State<PartEditor> createState() => _PartEditorState();
}

class _PartEditorState extends State<PartEditor> {
  late final _name = TextEditingController(text: widget.part?.name);
  late final _number = TextEditingController(text: widget.part?.partNumber);
  late final _unit = TextEditingController(text: widget.part?.unit ?? 'ea');
  late int _quantity = widget.part?.quantity ?? 1;
  late final Set<String> _vehicles = {...?widget.part?.compatibleVehicleIds};
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _number.dispose();
    _unit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = context.watch<GarageCubit>().state.vehicles;
    final editing = widget.part != null;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(TorqueSpace.screenX, 20, TorqueSpace.screenX, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(editing ? 'Edit part' : 'Add a part', style: TorqueText.heading(26)),
            const SizedBox(height: 14),
            TextField(
              controller: _name,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _number,
              style: const TextStyle(fontFamily: 'monospace'),
              decoration: const InputDecoration(labelText: 'Part number (optional)'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                QuantityStepper(
                  value: _quantity,
                  onChanged: (q) => setState(() => _quantity = q),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _unit,
                    decoration: const InputDecoration(labelText: 'Unit (ea, qt, L)'),
                  ),
                ),
              ],
            ),
            if (vehicles.isNotEmpty) ...[
              const SizedBox(height: 14),
              Text('FITS', style: TorqueText.label()),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  ChoicePill(
                    label: 'Any vehicle',
                    selected: _vehicles.isEmpty,
                    onTap: () => setState(_vehicles.clear),
                  ),
                  for (final v in vehicles)
                    ChoicePill(
                      label: v.model,
                      selected: _vehicles.contains(v.id),
                      onTap: () => setState(
                        () => _vehicles.contains(v.id) ? _vehicles.remove(v.id) : _vehicles.add(v.id),
                      ),
                    ),
                ],
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: 10),
              Text(_error!, style: TorqueText.body(13, weight: FontWeight.w600, color: TorqueColors.accent700)),
            ],
            const SizedBox(height: 18),
            Row(
              children: [
                if (editing) ...[
                  TorqueButton(
                    label: 'Delete',
                    kind: TorqueButtonKind.secondary,
                    height: 50,
                    onPressed: _confirmDelete,
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: TorqueButton(
                    label: editing ? 'Save' : 'Add to shelf',
                    height: 50,
                    fontSize: 16,
                    expand: true,
                    onPressed: _save,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    final name = _name.text.trim();
    if (name.isEmpty) return setState(() => _error = 'Give the part a name.');
    final number = _number.text.trim();
    final unit = _unit.text.trim();
    final navigator = Navigator.of(context);
    await context.read<PartsCubit>().save(Part(
          id: widget.part?.id ?? 'part-${DateTime.now().microsecondsSinceEpoch}',
          name: name,
          partNumber: number.isEmpty ? null : number,
          quantity: _quantity,
          unit: unit.isEmpty ? 'ea' : unit,
          compatibleVehicleIds: _vehicles.toList(),
        ));
    navigator.pop();
  }

  Future<void> _confirmDelete() async {
    final cubit = context.read<PartsCubit>();
    final navigator = Navigator.of(context);
    final reservedBy = cubit.state.reservedFor(widget.part!.id);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete ${widget.part!.name}?'),
        content: Text(reservedBy > 0
            ? 'Upcoming services still need this part. They will show it as missing.'
            : 'This removes it from your shelf.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok != true) return;
    await cubit.remove(widget.part!.id);
    navigator.pop();
  }
}

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({super.key, required this.value, required this.onChanged, this.min = 0});

  final int value;

  /// Lowest value the minus button goes to.
  final int min;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TorqueIconButton(
          icon: TorqueIcons.minus,
          tooltip: 'Decrease quantity',
          onPressed: value > min ? () => onChanged(value - 1) : null,
        ),
        SizedBox(
          width: 40,
          child: Semantics(
            label: 'Quantity',
            value: '$value',
            excludeSemantics: true,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: TorqueText.body(17, weight: FontWeight.w700).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
            ),
          ),
        ),
        TorqueIconButton(
          icon: TorqueIcons.plus,
          tooltip: 'Increase quantity',
          onPressed: () => onChanged(value + 1),
        ),
      ],
    );
  }
}

class ChoicePill extends StatelessWidget {
  const ChoicePill({super.key, required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: selected,
        excludeSemantics: true,
        label: label,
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
                style: TorqueText.body(13,
                    weight: FontWeight.w600,
                    color: selected ? TorqueColors.bg : TorqueColors.neutral800,
                    height: 1.3),
              ),
            ),
          ),
        ),
      );
}
