import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../state/garage_cubit.dart';
import '../../state/user_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_card.dart';
import '../../widgets/torque_segmented.dart';
import '../recalls/recalls_page.dart';
import 'vehicle_details_view_model.dart';
import 'vehicle_editors.dart';
import '../../widgets/torque_icon.dart';

Future<void> showVehicleDetails(BuildContext context, String vehicleId) =>
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => VehicleDetailsPage(vehicleId: vehicleId),
      ),
    );

/// Vehicle details: connects the cubits to [VehicleDetailsView].
class VehicleDetailsPage extends StatelessWidget {
  const VehicleDetailsPage({super.key, required this.vehicleId});

  final String vehicleId;

  @override
  Widget build(BuildContext context) {
    final garage = context.watch<GarageCubit>().state;
    final system = context.watch<UserCubit>().state.unitSystem;
    final vehicle = garage.vehicles.where((v) => v.id == vehicleId).firstOrNull;

    if (vehicle == null) {
      return Scaffold(
        body: SafeArea(
          child: Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.all(TorqueSpace.screenX),
              child: TorqueIconButton(
                icon: TorqueIcons.chevronLeft,
                tooltip: 'Back',
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ),
          ),
        ),
      );
    }

    final cubit = context.read<GarageCubit>();
    return VehicleDetailsView(
      model: VehicleDetailsViewModel.from(vehicle, system),
      onBack: () => Navigator.of(context).maybePop(),
      onEdit: () => showEditVehicle(context, vehicle),
      onAddMod: () => showAddMod(context, vehicle),
      onRemoveMod: (id) => cubit.removeMod(vehicle.id, id),
      onOpenRecalls: () => showRecalls(context, vehicle.id),
    );
  }
}

/// The design's Docs tab is not built: nothing stores documents yet.
class VehicleDetailsView extends StatefulWidget {
  const VehicleDetailsView({
    super.key,
    required this.model,
    this.initialTab = VehicleTab.specs,
    this.onBack,
    this.onEdit,
    this.onAddMod,
    this.onRemoveMod,
    this.onOpenRecalls,
  });

  final VehicleDetailsViewModel model;
  final VehicleTab initialTab;
  final VoidCallback? onBack;
  final VoidCallback? onEdit;
  final VoidCallback? onAddMod;
  final ValueChanged<String>? onRemoveMod;

  /// Shows the "Recalls" button when set.
  final VoidCallback? onOpenRecalls;

  @override
  State<VehicleDetailsView> createState() => _VehicleDetailsViewState();
}

class _VehicleDetailsViewState extends State<VehicleDetailsView> {
  late VehicleTab _tab = widget.initialTab;

  static const _recentCount = 2;

  @override
  Widget build(BuildContext context) {
    final m = widget.model;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            TorqueSpace.screenX,
            6,
            TorqueSpace.screenX,
            24,
          ),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TorqueIconButton(
                  icon: TorqueIcons.chevronLeft,
                  tooltip: 'Back',
                  onPressed: widget.onBack,
                ),
                Text(
                  'Vehicle',
                  style: TorqueText.body(
                    13,
                    weight: FontWeight.w600,
                    color: TorqueColors.neutral700,
                  ),
                ),
                TorqueButton(
                  label: 'Edit',
                  kind: TorqueButtonKind.secondary,
                  height: 44,
                  fontSize: 14,
                  onPressed: widget.onEdit,
                ),
              ],
            ),
            const SizedBox(height: TorqueSpace.blockGap),
            Container(
              height: 150,
              decoration: const BoxDecoration(
                color: TorqueColors.neutral200,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(999),
                  bottom: Radius.circular(32),
                ),
              ),
              child: const Center(
                child: TorqueIcon(
                  TorqueIcons.car,
                  size: 40,
                  color: TorqueColors.neutral600,
                ),
              ),
            ),
            const SizedBox(height: TorqueSpace.blockGap),
            Text(m.title, style: TorqueText.heading(28)),
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                m.idLine,
                style: TorqueText.body(
                  13,
                  color: TorqueColors.neutral700,
                  height: 1.3,
                ).copyWith(fontFamily: 'monospace'),
              ),
            ),
            if (widget.onOpenRecalls != null)
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: TorqueButton(
                    label: 'Recalls',
                    kind: TorqueButtonKind.secondary,
                    icon: TorqueIcons.triangleAlert,
                    onPressed: widget.onOpenRecalls,
                  ),
                ),
              ),
            const SizedBox(height: TorqueSpace.blockGap),
            Align(
              alignment: Alignment.centerLeft,
              child: TorqueSegmented<VehicleTab>(
                expand: false,
                options: {
                  VehicleTab.specs: 'Specs',
                  VehicleTab.mods: 'Mods · ${m.mods.length}',
                },
                value: _tab,
                onChanged: (t) => setState(() => _tab = t),
              ),
            ),
            const SizedBox(height: TorqueSpace.blockGap),
            ...switch (_tab) {
              VehicleTab.specs => _specs(m),
              VehicleTab.mods => _mods(m),
            },
          ],
        ),
      ),
    );
  }

  List<Widget> _specs(VehicleDetailsViewModel m) {
    final recent = m.mods.take(_recentCount).toList();
    return [
      TorqueCard(
        radius: TorqueRadius.lg,
        padding: const EdgeInsets.all(16),
        child: Wrap(
          runSpacing: 12,
          children: [
            for (final c in m.specs)
              FractionallySizedBox(
                widthFactor: .5,
                child: _SpecCellView(cell: c),
              ),
          ],
        ),
      ),
      if (recent.isNotEmpty) ...[
        const SizedBox(height: TorqueSpace.blockGap),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Recent mods', style: TorqueText.heading(20)),
            if (m.mods.length > recent.length)
              InkWell(
                onTap: () => setState(() => _tab = VehicleTab.mods),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 6,
                  ),
                  child: Text(
                    'See all',
                    style: TorqueText.body(
                      13,
                      weight: FontWeight.w600,
                      color: TorqueColors.accent700,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        for (final r in recent)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _ModRowView(row: r),
          ),
      ],
    ];
  }

  List<Widget> _mods(VehicleDetailsViewModel m) => [
    if (m.mods.isEmpty)
      TorqueCard(
        color: TorqueColors.neutral100,
        radius: TorqueRadius.row,
        padding: const EdgeInsets.all(16),
        child: Text(
          'No mods yet. Add one to track it and the upkeep it brings.',
          style: TorqueText.body(13, color: TorqueColors.neutral700),
        ),
      )
    else
      for (final r in m.mods)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: _ModRowView(
            row: r,
            onRemove: widget.onRemoveMod == null
                ? null
                : () => _confirmRemove(r),
          ),
        ),
    const SizedBox(height: 6),
    TorqueButton(
      label: 'Add a mod',
      icon: TorqueIcons.plus,
      kind: TorqueButtonKind.secondary,
      height: 48,
      expand: true,
      onPressed: widget.onAddMod,
    ),
  ];

  Future<void> _confirmRemove(ModRow row) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Remove ${row.title}?'),
        content: const Text(
          'Maintenance items this mod added to the schedule are removed too.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (ok == true) widget.onRemoveMod?.call(row.id);
  }
}

class _SpecCellView extends StatelessWidget {
  const _SpecCellView({required this.cell});

  final SpecCell cell;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          cell.label,
          style: TorqueText.body(
            11,
            color: TorqueColors.neutral700,
            height: 1.3,
          ),
        ),
        Text(
          cell.value,
          style: TorqueText.body(13, weight: FontWeight.w600, height: 1.3),
        ),
      ],
    ),
  );
}

class _ModRowView extends StatelessWidget {
  const _ModRowView({required this.row, this.onRemove});

  final ModRow row;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) => TorqueCard(
    color: TorqueColors.neutral100,
    radius: TorqueRadius.row,
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    child: Row(
      children: [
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
                row.subtitle,
                style: TorqueText.body(
                  12,
                  color: TorqueColors.neutral700,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
        if (onRemove != null)
          IconButton(
            tooltip: 'Remove ${row.title}',
            icon: const TorqueIcon(
              TorqueIcons.trash2,
              size: 18,
              color: TorqueColors.neutral700,
            ),
            onPressed: onRemove,
          ),
      ],
    ),
  );
}
