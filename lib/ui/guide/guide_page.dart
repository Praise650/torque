import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/repositories.dart';
import '../../domain/domain.dart';
import '../../domain/units.dart';
import '../../state/schedule_cubit.dart';
import '../../state/user_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_card.dart';
import '../../widgets/torque_tag.dart';
import '../format.dart';
import '../log_service/log_service_page.dart';
import '../../widgets/torque_icon.dart';

Future<void> showGuide(BuildContext context, String guideId) => Navigator.of(context)
    .push(MaterialPageRoute<void>(builder: (_) => GuidePage(guideId: guideId)));

/// DIY guide: connects the guide repository and schedule to [GuideView].
class GuidePage extends StatelessWidget {
  const GuidePage({super.key, required this.guideId});

  final String guideId;

  @override
  Widget build(BuildContext context) {
    final units = Units(context.watch<UserCubit>().state.unitSystem);
    final schedule = context.watch<ScheduleCubit>().state;

    final repo = context.read<Repositories>().guides;
    return StreamBuilder<Set<String>>(
      stream: repo.watchSavedIds(),
      builder: (context, savedSnap) => StreamBuilder<List<Guide>>(
      stream: repo.watchAll(),
      builder: (context, snap) {
        final guide = snap.data?.where((g) => g.id == guideId).firstOrNull;
        if (guide == null) {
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
        // Schedule items this guide performs on the selected vehicle.
        final linked = [
          for (final e in schedule.entries)
            if (e.item.guideId == guide.id) e.item.id,
        ];
        return GuideView(
          guide: guide,
          units: units,
          linkedItemIds: linked,
          saved: savedSnap.data?.contains(guide.id) ?? false,
          onToggleSaved: (saved) => repo.setSaved(guide.id, saved),
          onBack: () => Navigator.of(context).maybePop(),
          onLogService: (ids) => Navigator.of(context).pushReplacement(logServiceRoute(ids)),
        );
      },
      ),
    );
  }
}

class GuideView extends StatefulWidget {
  const GuideView({
    super.key,
    required this.guide,
    required this.units,
    this.linkedItemIds = const [],
    this.saved = false,
    this.onToggleSaved,
    this.onBack,
    this.onLogService,
  });

  final Guide guide;
  final Units units;

  /// Schedule items completed by this guide; the last step offers to log them.
  final List<String> linkedItemIds;
  final VoidCallback? onBack;
  final ValueChanged<List<String>>? onLogService;

  /// Whether the guide is bookmarked; [onToggleSaved] gets the new value.
  final bool saved;
  final ValueChanged<bool>? onToggleSaved;

  @override
  State<GuideView> createState() => _GuideViewState();
}

class _GuideViewState extends State<GuideView> {
  int _current = 0;

  @override
  Widget build(BuildContext context) {
    final g = widget.guide;
    final steps = g.steps;
    final isLast = _current >= steps.length - 1;
    final logs = isLast && widget.linkedItemIds.isNotEmpty;

    return Scaffold(
      body: Column(
        children: [
          _Hero(
            onBack: widget.onBack,
            saved: widget.saved,
            onToggleSaved: widget.onToggleSaved == null ? null : () => widget.onToggleSaved!(!widget.saved),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(TorqueSpace.screenX, 16, TorqueSpace.screenX, 16),
              children: [
                if (g.kicker != null) SectionLabel(g.kicker!, urgent: true),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(g.title, style: TorqueText.heading(28)),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(_meta(g), style: TorqueText.body(13, color: TorqueColors.neutral700, height: 1.3)),
                ),
                if (g.torqueSpecs.isNotEmpty) ...[
                  const SizedBox(height: TorqueSpace.blockGap),
                  Row(
                    children: [
                      for (final (i, s) in g.torqueSpecs.take(3).indexed) ...[
                        if (i > 0) const SizedBox(width: 8),
                        Expanded(child: _SpecTile(label: s.label, value: formatTorque(s, widget.units))),
                      ],
                    ],
                  ),
                ],
                if (g.tools.isNotEmpty) ...[
                  const SizedBox(height: TorqueSpace.blockGap),
                  Text('Tools', style: TorqueText.body(12, color: TorqueColors.neutral700, height: 1.3)),
                  const SizedBox(height: 6),
                  Wrap(spacing: 6, runSpacing: 6, children: [for (final t in g.tools) TorqueTag(t)]),
                ],
                const SizedBox(height: TorqueSpace.blockGap),
                if (steps.isEmpty)
                  Text('This guide has no steps yet.',
                      style: TorqueText.body(13, color: TorqueColors.neutral700))
                else
                  for (final (i, s) in steps.indexed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _StepRow(
                        number: i + 1,
                        step: s,
                        state: i < _current
                            ? _StepState.done
                            : i == _current
                                ? _StepState.current
                                : _StepState.upcoming,
                        onTap: () => setState(() => _current = i),
                      ),
                    ),
              ],
            ),
          ),
          if (steps.isNotEmpty)
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(TorqueSpace.screenX, 8, TorqueSpace.screenX, 12),
                child: Row(
                  children: [
                    TorqueButton(
                      label: 'Step ${_current + 1} of ${steps.length}',
                      kind: TorqueButtonKind.secondary,
                      height: 52,
                      // Tap to step back.
                      onPressed: _current > 0 ? () => setState(() => _current--) : null,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TorqueButton(
                        label: logs ? 'Log this service' : isLast ? 'Done' : 'Next step',
                        height: 52,
                        fontSize: 16,
                        expand: true,
                        onPressed: () {
                          if (!isLast) return setState(() => _current++);
                          logs ? widget.onLogService?.call(widget.linkedItemIds) : widget.onBack?.call();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _meta(Guide g) {
    final m = g.duration.inMinutes;
    return [
      m >= 60 ? '${m ~/ 60} h${m % 60 == 0 ? '' : ' ${m % 60} min'}' : '$m min',
      switch (g.difficulty) {
        GuideDifficulty.easy => 'Easy',
        GuideDifficulty.moderate => 'Moderate',
        GuideDifficulty.hard => 'Hard',
      },
      '${g.steps.length} steps',
    ].join(' · ');
  }
}

/// Placeholder hero (no photo assets yet) with the design's rounded
/// bottom-left corner and floating back and bookmark buttons.
class _Hero extends StatelessWidget {
  const _Hero({this.onBack, this.saved = false, this.onToggleSaved});

  final VoidCallback? onBack;
  final bool saved;
  final VoidCallback? onToggleSaved;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: TorqueColors.neutral200,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(120)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(TorqueSpace.screenX, 6, TorqueSpace.screenX, 0),
          child: Align(
            alignment: Alignment.topCenter,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TorqueIconButton(
                  icon: TorqueIcons.chevronLeft,
                  tooltip: 'Back',
                  onPressed: onBack,
                ),
                if (onToggleSaved != null)
                  Semantics(
                    toggled: saved,
                    child: TorqueIconButton(
                      icon: saved ? TorqueIcons.bookmarkFilled : TorqueIcons.bookmark,
                      tooltip: saved ? 'Remove from saved' : 'Save guide',
                      primary: saved,
                      onPressed: onToggleSaved,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SpecTile extends StatelessWidget {
  const _SpecTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: TorqueColors.surface,
          borderRadius: BorderRadius.circular(TorqueRadius.tile),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TorqueText.body(11, color: TorqueColors.neutral700, height: 1.3)),
            Text(value, style: TorqueText.body(14, weight: FontWeight.w700, height: 1.4)),
          ],
        ),
      );
}

enum _StepState { done, current, upcoming }

class _StepRow extends StatelessWidget {
  const _StepRow({required this.number, required this.step, required this.state, required this.onTap});

  final int number;
  final GuideStep step;
  final _StepState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (fill, border) = switch (state) {
      _StepState.done || _StepState.upcoming => (TorqueColors.neutral100, null),
      _StepState.current => (TorqueColors.surface, TorqueColors.accent),
    };
    return Semantics(
      button: true,
      selected: state == _StepState.current,
      label: 'Step $number: ${step.title}${state == _StepState.done ? ', done' : ''}',
      excludeSemantics: true,
      child: Material(
        color: fill,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(TorqueRadius.row),
          side: border == null ? BorderSide.none : BorderSide(color: border, width: 2),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Marker(number: number, state: state),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.title,
                        style: TorqueText.body(
                          14,
                          weight: state == _StepState.current ? FontWeight.w700 : FontWeight.w400,
                          color: state == _StepState.done ? TorqueColors.neutral700 : TorqueColors.text,
                          height: 1.4,
                        ).copyWith(decoration: state == _StepState.done ? TextDecoration.lineThrough : null),
                      ),
                      if (state == _StepState.current && step.body != null)
                        Text(step.body!, style: TorqueText.body(12, color: TorqueColors.neutral700, height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Marker extends StatelessWidget {
  const _Marker({required this.number, required this.state});

  final int number;
  final _StepState state;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (state) {
      _StepState.done => (TorqueColors.accent2Fill, Colors.white),
      _StepState.current => (TorqueColors.accentFill, TorqueColors.bg),
      _StepState.upcoming => (TorqueColors.neutral300, TorqueColors.text),
    };
    return Container(
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: state == _StepState.done
          ? TorqueIcon(TorqueIcons.check, size: 14, color: fg)
          : Text(
              '$number',
              style: TorqueText.body(
                12,
                weight: FontWeight.w700,
                color: fg,
                height: 1.2,
              ),
            ),
    );
  }
}
