import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/repositories.dart';
import '../../domain/domain.dart';
import '../../shell/app_shell.dart';
import '../../state/garage_cubit.dart';
import '../../state/schedule_cubit.dart';
import '../../state/user_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_card.dart';
import '../../widgets/torque_progress_bar.dart';
import '../../widgets/torque_segmented.dart';
import '../../widgets/torque_tag.dart';
import '../format.dart';
import '../log_service/log_service_page.dart';
import 'schedule_view_model.dart';
import '../../widgets/torque_icon.dart';

/// Service schedule: connects the cubits (and guide lookups) to [ScheduleView].
class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final garage = context.watch<GarageCubit>().state;
    final schedule = context.watch<ScheduleCubit>().state;
    final user = context.watch<UserCubit>().state;

    if (!garage.loaded || !schedule.loaded) return const SizedBox.shrink();

    return StreamBuilder<List<Guide>>(
      stream: context.read<Repositories>().guides.watchAll(),
      builder: (context, snap) {
        final model = ScheduleViewModel.from(
          garage: garage,
          schedule: schedule,
          user: user,
          guides: {for (final g in snap.data ?? const <Guide>[]) g.id: g},
        );
        return model == null
            ? const _NoVehicle()
            : ScheduleView(
                model: model,
                onAdd: () => showLogService(context),
                onLogDone: (id) => showLogService(context, itemIds: [id]),
                onFindShop: (_) => ShellNavigator.of(context).goTo(ShellTab.map),
              );
      },
    );
  }
}

/// Actions are optional callbacks so the view can be built without a router.
/// "Find a shop" and card taps are still unwired (Map and item detail pending).
class ScheduleView extends StatefulWidget {
  const ScheduleView({
    super.key,
    required this.model,
    this.initialTab = ScheduleTab.upcoming,
    this.onAdd,
    this.onLogDone,
    this.onFindShop,
    this.onOpenItem,
  });

  final ScheduleViewModel model;
  final ScheduleTab initialTab;
  final VoidCallback? onAdd;
  final ValueChanged<String>? onLogDone;
  final ValueChanged<String>? onFindShop;
  final ValueChanged<String>? onOpenItem;

  @override
  State<ScheduleView> createState() => _ScheduleViewState();
}

class _ScheduleViewState extends State<ScheduleView> {
  late ScheduleTab _tab = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    final m = widget.model;
    return ListView(
      padding: const EdgeInsets.fromLTRB(TorqueSpace.screenX, 8, TorqueSpace.screenX, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Schedule', style: TorqueText.heading(30)),
                  Text(m.vehicleLine, style: TorqueText.body(13, color: TorqueColors.neutral700, height: 1.3)),
                ],
              ),
            ),
            TorqueIconButton(
              icon: TorqueIcons.plus,
              primary: true,
              onPressed: widget.onAdd,
              tooltip: 'Log service',
            ),
          ],
        ),
        const SizedBox(height: TorqueSpace.blockGap),
        Align(
          alignment: Alignment.centerLeft,
          child: TorqueSegmented<ScheduleTab>(
            expand: false,
            options: const {
              ScheduleTab.upcoming: 'Upcoming',
              ScheduleTab.history: 'History',
              ScheduleTab.plan: 'Plan',
            },
            value: _tab,
            onChanged: (t) => setState(() => _tab = t),
          ),
        ),
        const SizedBox(height: TorqueSpace.blockGap),
        ...switch (_tab) {
          ScheduleTab.upcoming => _upcoming(m),
          ScheduleTab.history => _history(m),
          ScheduleTab.plan => _plan(m),
        },
      ],
    );
  }

  List<Widget> _upcoming(ScheduleViewModel m) {
    if (m.nothingUpcoming) return const [_Empty('Nothing scheduled for this vehicle yet.')];
    return [
      if (m.overdue.isNotEmpty) ...[
        SectionLabel(m.overdueTitle, urgent: true),
        const SizedBox(height: 10),
        for (final c in m.overdue) _spaced(_UpcomingCardView(card: c, onTap: _open(c.itemId), onLogDone: widget.onLogDone, onFindShop: widget.onFindShop)),
      ],
      if (m.soon.isNotEmpty) ...[
        if (m.overdue.isNotEmpty) const SizedBox(height: 4),
        SectionLabel(m.soonTitle),
        const SizedBox(height: 10),
        for (final c in m.soon) _spaced(_UpcomingCardView(card: c, onTap: _open(c.itemId))),
      ],
      if (m.later.isNotEmpty) ...[
        if (m.overdue.isNotEmpty || m.soon.isNotEmpty) const SizedBox(height: 4),
        const SectionLabel('Later'),
        const SizedBox(height: 10),
        for (final r in m.later) _spaced(_LaterRowView(row: r, onTap: _open(r.itemId)), gap: 8),
      ],
    ];
  }

  List<Widget> _history(ScheduleViewModel m) {
    if (m.history.isEmpty) return const [_Empty('No services logged yet.')];
    return [for (final r in m.history) _spaced(_HistoryRowView(row: r), gap: 8)];
  }

  List<Widget> _plan(ScheduleViewModel m) {
    if (m.plan.isEmpty) return const [_Empty('No maintenance plan for this vehicle yet.')];
    return [for (final r in m.plan) _spaced(_PlanRowView(row: r, onTap: _open(r.itemId)), gap: 8)];
  }

  VoidCallback? _open(String id) => widget.onOpenItem == null ? null : () => widget.onOpenItem!(id);

  Widget _spaced(Widget child, {double gap = 12}) =>
      Padding(padding: EdgeInsets.only(bottom: gap), child: child);
}

class _UpcomingCardView extends StatelessWidget {
  const _UpcomingCardView({required this.card, this.onTap, this.onLogDone, this.onFindShop});

  final UpcomingCard card;
  final VoidCallback? onTap;
  final ValueChanged<String>? onLogDone;
  final ValueChanged<String>? onFindShop;

  @override
  Widget build(BuildContext context) {
    return TorqueCard(
      radius: TorqueRadius.lg,
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(card.title, style: TorqueText.body(15, weight: FontWeight.w700, height: 1.3)),
                    if (card.spec != null)
                      Text(card.spec!, style: TorqueText.body(12, color: TorqueColors.neutral700, height: 1.3)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              switch (card.tag) {
                CardTag.overdueBy => TorqueTag(card.tagLabel!, kind: TorqueTagKind.accent),
                CardTag.partsOnHand => const TorqueTag('Parts on hand', kind: TorqueTagKind.accent2),
                CardTag.none => const SizedBox.shrink(),
              },
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, b) in card.bars.indexed) ...[
                if (i > 0) const SizedBox(width: 12),
                Expanded(child: _LabeledBar(bar: b)),
              ],
            ],
          ),
          if (card.guideLine != null) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                const TorqueIcon(
                  TorqueIcons.bookOpen,
                  size: 16,
                  color: TorqueColors.neutral800,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    card.guideLine!,
                    style: TorqueText.body(12, color: TorqueColors.neutral800, height: 1.3),
                  ),
                ),
              ],
            ),
          ],
          if (card.showActions) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TorqueButton(
                    label: 'Log as done',
                    height: 40,
                    expand: true,
                    onPressed: onLogDone == null ? null : () => onLogDone!(card.itemId),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TorqueButton(
                    label: 'Find a shop',
                    kind: TorqueButtonKind.secondary,
                    height: 40,
                    expand: true,
                    onPressed: onFindShop == null ? null : () => onFindShop!(card.itemId),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _LabeledBar extends StatelessWidget {
  const _LabeledBar({required this.bar});

  final BarData bar;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                bar.label,
                overflow: TextOverflow.ellipsis,
                style: TorqueText.body(11, color: TorqueColors.neutral700, height: 1.3),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              bar.trailing,
              style: TorqueText.body(
                11,
                weight: FontWeight.w700,
                color: bar.emphasizeTrailing ? TorqueColors.accent800 : TorqueColors.text,
                height: 1.3,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        TorqueProgressBar(value: bar.value, status: bar.status.ui),
      ],
    );
  }
}

class _LaterRowView extends StatelessWidget {
  const _LaterRowView({required this.row, this.onTap});

  final LaterRow row;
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(row.title, style: TorqueText.body(14, weight: FontWeight.w700, height: 1.3)),
                Text(row.subtitle, style: TorqueText.body(12, color: TorqueColors.neutral700, height: 1.3)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 64,
            child: TorqueProgressBar(
              value: row.progress,
              status: TorqueStatus.ok,
              trackColor: TorqueColors.neutral300,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryRowView extends StatelessWidget {
  const _HistoryRowView({required this.row});

  final HistoryRow row;

  @override
  Widget build(BuildContext context) {
    return TorqueCard(
      color: TorqueColors.neutral100,
      radius: TorqueRadius.row,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(row.title, style: TorqueText.body(14, weight: FontWeight.w700, height: 1.3)),
                Text(row.subtitle, style: TorqueText.body(12, color: TorqueColors.neutral700, height: 1.3)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (row.cost != null)
                Text(row.cost!, style: TorqueText.body(14, weight: FontWeight.w700, height: 1.3)),
              TorqueTag(row.who, kind: row.who == 'DIY' ? TorqueTagKind.accent2 : TorqueTagKind.neutral),
            ],
          ),
        ],
      ),
    );
  }
}

class _PlanRowView extends StatelessWidget {
  const _PlanRowView({required this.row, this.onTap});

  final PlanRow row;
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(row.title, style: TorqueText.body(14, weight: FontWeight.w700, height: 1.3)),
                Text(row.interval, style: TorqueText.body(12, color: TorqueColors.neutral700, height: 1.3)),
                Text(row.lastDone, style: TorqueText.body(12, color: TorqueColors.neutral700, height: 1.3)),
              ],
            ),
          ),
          if (row.nextDue != null) ...[
            const SizedBox(width: 8),
            Text(row.nextDue!, style: TorqueText.body(12, weight: FontWeight.w600, color: TorqueColors.accent700)),
          ],
        ],
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty(this.message);

  final String message;

  @override
  Widget build(BuildContext context) => TorqueCard(
        color: TorqueColors.neutral100,
        radius: TorqueRadius.row,
        padding: const EdgeInsets.all(16),
        child: Text(message, style: TorqueText.body(13, color: TorqueColors.neutral700)),
      );
}

class _NoVehicle extends StatelessWidget {
  const _NoVehicle();

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(TorqueSpace.screenX),
          child: Text(
            'Add a vehicle to see its maintenance schedule.',
            style: TorqueText.body(15, color: TorqueColors.neutral800),
            textAlign: TextAlign.center,
          ),
        ),
      );
}
