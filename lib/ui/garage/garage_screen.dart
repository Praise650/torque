import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shell/app_shell.dart';
import '../../state/garage_cubit.dart';
import '../../state/schedule_cubit.dart';
import '../../state/user_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_card.dart';
import '../../widgets/torque_tag.dart';
import '../add_vehicle/add_vehicle_page.dart';
import '../recalls/recalls_page.dart';
import '../format.dart';
import 'garage_view_model.dart';
import '../../widgets/torque_icon.dart';
import '../../widgets/torque_link.dart';

/// Garage (home): connects the cubits to [GarageView].
class GarageScreen extends StatelessWidget {
  const GarageScreen({super.key, this.now = DateTime.now});

  final DateTime Function() now;

  @override
  Widget build(BuildContext context) {
    final garage = context.watch<GarageCubit>().state;
    final schedule = context.watch<ScheduleCubit>().state;
    final user = context.watch<UserCubit>().state;

    if (!garage.loaded) return const SizedBox.shrink();

    final model = GarageViewModel.from(garage: garage, schedule: schedule, user: user, now: now());
    if (model == null) return _EmptyGarage(onAdd: () => showAddVehicle(context));

    return GarageView(
      model: model,
      onSelectVehicle: context.read<GarageCubit>().select,
      onOpenRecall: () => showRecalls(context, garage.selected!.id),
      onAddVehicle: () => showAddVehicle(context),
      // Keep the last row clear of Android's floating "Log service" button.
      bottomPadding: Theme.of(context).platform == TargetPlatform.iOS ? 24 : 96,
      onOpenSchedule: () => ShellNavigator.of(context).goTo(ShellTab.schedule),
    );
  }
}

class GarageView extends StatelessWidget {
  const GarageView({
    super.key,
    required this.model,
    this.onSelectVehicle,
    this.onAddVehicle,
    this.onOpenAlerts,
    this.onOpenRecall,
    this.onOpenSchedule,
    this.onOpenItem,
    this.bottomPadding = 24,
  });

  final GarageViewModel model;
  final double bottomPadding;
  final ValueChanged<String>? onSelectVehicle;
  final VoidCallback? onAddVehicle;
  final VoidCallback? onOpenAlerts;
  final VoidCallback? onOpenRecall;
  final VoidCallback? onOpenSchedule;
  final ValueChanged<String>? onOpenItem;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(TorqueSpace.screenX, 8, TorqueSpace.screenX, bottomPadding),
      children: [
        _TopBar(
          model: model,
          onSelect: onSelectVehicle,
          onAdd: onAddVehicle,
          onBell: onOpenAlerts,
        ),
        const SizedBox(height: TorqueSpace.blockGap),
        _HeroCard(model: model),
        if (model.recall != null) ...[
          const SizedBox(height: TorqueSpace.blockGap),
          _RecallBanner(data: model.recall!, onTap: onOpenRecall),
        ],
        const SizedBox(height: TorqueSpace.blockGap),
        _NextUpHeader(onSchedule: onOpenSchedule),
        const SizedBox(height: 10),
        if (model.nextUp.isEmpty)
          const _NothingDue()
        else
          for (final row in model.nextUp) ...[
            _NextUpTile(row: row, onTap: onOpenItem == null ? null : () => onOpenItem!(row.itemId)),
            const SizedBox(height: 8),
          ],
      ],
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.model, this.onSelect, this.onAdd, this.onBell});

  final GarageViewModel model;
  final ValueChanged<String>? onSelect;
  final VoidCallback? onAdd;
  final VoidCallback? onBell;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final c in model.chips) ...[
                  _Chip(
                    label: c.label,
                    selected: c.selected,
                    onTap: onSelect == null ? null : () => onSelect!(c.id),
                  ),
                  const SizedBox(width: 6),
                ],
                _Chip(label: '+', semanticLabel: 'Add vehicle', onTap: onAdd),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        TorqueIconButton(
          icon: TorqueIcons.bell,
          onPressed: onBell,
          showDot: model.hasAlerts,
          tooltip: model.hasAlerts ? 'Alerts (unread)' : 'Alerts',
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, this.selected = false, this.onTap, this.semanticLabel});

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: semanticLabel ?? label,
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
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.model});

  final GarageViewModel model;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(TorqueRadius.hero),
      child: ColoredBox(
        color: TorqueColors.surface,
        child: Stack(
          children: [
            Positioned(
              right: -50,
              top: -50,
              child: Container(
                width: 180,
                height: 180,
                decoration: const BoxDecoration(color: TorqueColors.accent200, shape: BoxShape.circle),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(model.heroTitle, style: TorqueText.body(13, color: TorqueColors.neutral700, height: 1.3)),
                  const SizedBox(height: 2),
                  Semantics(
                    label: 'Odometer ${model.odometer} ${model.odometerUnit}',
                    excludeSemantics: true,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              model.odometer,
                              style: TorqueText.heading(44).copyWith(
                                height: 1,
                                fontFeatures: const [FontFeature.tabularFigures()],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(model.odometerUnit, style: TorqueText.body(15, weight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: model.syncLive ? TorqueColors.accent2 : TorqueColors.neutral500,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          model.syncLine,
                          style: TorqueText.body(12, color: TorqueColors.accent2_800, height: 1.3),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      for (final (i, t) in model.stats.indexed) ...[
                        if (i > 0) const SizedBox(width: 8),
                        Expanded(child: _StatTileView(tile: t)),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTileView extends StatelessWidget {
  const _StatTileView({required this.tile});

  final StatTile tile;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: TorqueColors.bg,
        borderRadius: BorderRadius.circular(TorqueRadius.tile),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(tile.label, style: TorqueText.body(11, color: TorqueColors.neutral700, height: 1.3)),
          Text(
            tile.value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TorqueText.body(15, weight: FontWeight.w700, height: 1.4)
                .copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
          ),
        ],
      ),
    );
  }
}

class _RecallBanner extends StatelessWidget {
  const _RecallBanner({required this.data, this.onTap});

  final RecallBannerData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return TorqueCard(
      color: TorqueColors.accent100,
      borderColor: TorqueColors.accent300,
      radius: TorqueRadius.lg,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: TorqueColors.accent,
              shape: BoxShape.circle,
            ),
            child: const TorqueIcon(
              TorqueIcons.triangleAlert,
              size: 20,
              color: TorqueColors.bg,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: TorqueText.body(14, weight: FontWeight.w700, color: TorqueColors.accent900, height: 1.3),
                ),
                Text(
                  data.summary,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TorqueText.body(12, color: TorqueColors.accent800, height: 1.3),
                ),
              ],
            ),
          ),
          const TorqueIcon(
            TorqueIcons.chevronRight,
            size: 20,
            color: TorqueColors.accent800,
          ),
        ],
      ),
    );
  }
}

class _NextUpHeader extends StatelessWidget {
  const _NextUpHeader({this.onSchedule});

  final VoidCallback? onSchedule;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Semantics(
          header: true,
          child: Text('Next up', style: TorqueText.heading(20)),
        ),
        TorqueLink('Schedule', onTap: onSchedule),
      ],
    );
  }
}

class _NextUpTile extends StatelessWidget {
  const _NextUpTile({required this.row, this.onTap});

  final NextUpRow row;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return TorqueCard(
      color: TorqueColors.neutral100,
      radius: TorqueRadius.row,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: row.status.ui.color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(row.title, style: TorqueText.body(14, weight: FontWeight.w700, height: 1.3)),
                Text(row.subtitle, style: TorqueText.body(12, color: TorqueColors.neutral700, height: 1.3)),
              ],
            ),
          ),
          switch (row.trailing) {
            NextUpTrailing.overdueTag => const TorqueTag('Overdue', kind: TorqueTagKind.accent),
            NextUpTrailing.partsOnHand => Text(
                'Parts ✓',
                style: TorqueText.body(12, weight: FontWeight.w600, color: TorqueColors.accent2_800),
              ),
            NextUpTrailing.none => const SizedBox.shrink(),
          },
        ],
      ),
    );
  }
}

class _NothingDue extends StatelessWidget {
  const _NothingDue();

  @override
  Widget build(BuildContext context) => TorqueCard(
        color: TorqueColors.neutral100,
        radius: TorqueRadius.row,
        padding: const EdgeInsets.all(16),
        child: Text(
          'Nothing scheduled for this vehicle yet.',
          style: TorqueText.body(13, color: TorqueColors.neutral700),
        ),
      );
}

class _EmptyGarage extends StatelessWidget {
  const _EmptyGarage({this.onAdd});

  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(TorqueSpace.screenX),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Your garage is empty', style: TorqueText.heading(28), textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(
                'Add a vehicle to start tracking intervals, parts and recalls.',
                style: TorqueText.body(15, color: TorqueColors.neutral800),
                textAlign: TextAlign.center,
              ),
              if (onAdd != null) ...[
                const SizedBox(height: 20),
                TorqueButton(label: 'Add a vehicle', height: 54, fontSize: 17, onPressed: onAdd),
              ],
            ],
          ),
        ),
      );
}
