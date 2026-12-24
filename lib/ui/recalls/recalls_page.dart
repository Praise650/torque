import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/domain.dart';
import '../../state/garage_cubit.dart';
import '../../state/recall_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_card.dart';
import '../../widgets/torque_icon.dart';
import '../../widgets/torque_tag.dart';
import '../format.dart';

Future<void> showRecalls(BuildContext context, String vehicleId) =>
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => RecallsPage(vehicleId: vehicleId)),
    );

/// Recalls for one vehicle: connects the cubits to [RecallsView].
class RecallsPage extends StatefulWidget {
  const RecallsPage({super.key, required this.vehicleId});

  final String vehicleId;

  @override
  State<RecallsPage> createState() => _RecallsPageState();
}

class _RecallsPageState extends State<RecallsPage> {
  // The Garage only holds the selected vehicle's recalls.
  late final _recalls = context.read<RecallCubit>().watch(widget.vehicleId);

  @override
  Widget build(BuildContext context) {
    final vehicleId = widget.vehicleId;
    final vehicle = context
        .watch<GarageCubit>()
        .state
        .vehicles
        .where((v) => v.id == vehicleId)
        .firstOrNull;
    final state = context.watch<RecallCubit>().state;
    final cubit = context.read<RecallCubit>();

    return StreamBuilder<List<Recall>>(
      stream: _recalls,
      builder: (context, snapshot) => RecallsView(
        vehicleName: vehicle?.displayName ?? '',
        vin: vehicle?.vin ?? '',
        recalls: snapshot.data ?? const [],
        checkedAt: state.checkedAt[vehicleId],
        checking: state.checking.contains(vehicleId),
        failed: state.failed.contains(vehicleId),
        onBack: () => Navigator.of(context).maybePop(),
        onCheck: () => cubit.checkNow(vehicleId),
        onResolved: cubit.setResolved,
      ),
    );
  }
}

class RecallsView extends StatelessWidget {
  const RecallsView({
    super.key,
    required this.vehicleName,
    required this.vin,
    required this.recalls,
    this.checkedAt,
    this.checking = false,
    this.failed = false,
    this.onBack,
    this.onCheck,
    this.onResolved,
  });

  final String vehicleName;
  final String vin;

  /// Open first.
  final List<Recall> recalls;

  /// Last successful lookup.
  final DateTime? checkedAt;
  final bool checking;
  final bool failed;
  final VoidCallback? onBack;
  final VoidCallback? onCheck;
  final void Function(Recall recall, bool resolved)? onResolved;

  static final _muted = TorqueText.body(13, color: TorqueColors.neutral700);

  String get _status {
    if (checking) return 'Checking…';
    final last = checkedAt == null
        ? 'Not checked yet'
        : 'Last checked ${formatDate(checkedAt!)}';
    return failed ? 'Couldn’t check. $last.' : '$last.';
  }

  @override
  Widget build(BuildContext context) {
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
            Align(
              alignment: Alignment.centerLeft,
              child: TorqueIconButton(
                icon: TorqueIcons.chevronLeft,
                tooltip: 'Back',
                onPressed: onBack,
              ),
            ),
            const SizedBox(height: TorqueSpace.blockGap),
            Semantics(
              header: true,
              child: Text('Recalls', style: TorqueText.heading(28)),
            ),
            Text(vehicleName, style: _muted),
            const SizedBox(height: TorqueSpace.blockGap),
            Text(
              'NHTSA lists recalls by year and model, so some of these may not '
              'apply to your car. Enter your VIN at nhtsa.gov/recalls to check '
              'it. US recalls only.',
              style: _muted,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                TorqueButton(
                  label: 'Copy VIN',
                  kind: TorqueButtonKind.secondary,
                  onPressed: vin.isEmpty
                      ? null
                      : () async {
                          final messenger = ScaffoldMessenger.of(context);
                          await Clipboard.setData(ClipboardData(text: vin));
                          messenger.showSnackBar(
                            const SnackBar(content: Text('VIN copied')),
                          );
                        },
                ),
                TorqueButton(
                  label: 'Check now',
                  kind: TorqueButtonKind.secondary,
                  onPressed: checking ? null : onCheck,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Semantics(liveRegion: true, child: Text(_status, style: _muted)),
            const SizedBox(height: TorqueSpace.blockGap),
            if (recalls.isEmpty && checkedAt != null)
              TorqueCard(
                radius: TorqueRadius.lg,
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Nothing found under “$vehicleName”. NHTSA may list this '
                  'model under another name, so check your VIN to be sure.',
                  style: TorqueText.body(14),
                ),
              ),
            for (final r in recalls) ...[
              _RecallCard(recall: r, onResolved: onResolved),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}

class _RecallCard extends StatelessWidget {
  const _RecallCard({required this.recall, this.onResolved});

  final Recall recall;
  final void Function(Recall recall, bool resolved)? onResolved;

  @override
  Widget build(BuildContext context) {
    final r = recall;
    final warning = !r.isOpen
        ? null
        : r.parkIt
        ? 'NHTSA advises not driving affected vehicles until repaired.'
        : r.parkOutside
        ? 'NHTSA advises parking affected vehicles outside, away from buildings.'
        : null;

    Widget section(String label, String text) => Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TorqueText.body(12, weight: FontWeight.w700)),
          Text(text, style: TorqueText.body(13)),
        ],
      ),
    );

    return TorqueCard(
      radius: TorqueRadius.lg,
      padding: const EdgeInsets.all(16),
      color: r.isOpen ? TorqueColors.accent100 : TorqueColors.surface,
      borderColor: r.isOpen ? TorqueColors.accent300 : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'NHTSA ${r.shortId}',
                style: TorqueText.body(14, weight: FontWeight.w700),
              ),
              if (!r.isOpen) const TorqueTag('Done'),
            ],
          ),
          if (r.reportedOn != null)
            Text(
              'Reported ${formatDate(r.reportedOn!)}',
              style: TorqueText.body(12, color: TorqueColors.neutral800),
            ),
          if (warning != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                warning,
                style: TorqueText.body(
                  14,
                  weight: FontWeight.w700,
                  color: TorqueColors.accent900,
                ),
              ),
            ),
          if (r.component != null) section('Component', r.component!),
          section('Problem', r.summary),
          if (r.consequence != null) section('Risk', r.consequence!),
          if (r.remedy != null) section('Fix', r.remedy!),
          const SizedBox(height: 8),
          TorqueButton(
            label: r.isOpen ? 'Mark as done' : 'Mark as not done',
            kind: TorqueButtonKind.ghost,
            onPressed: onResolved == null
                ? null
                : () => onResolved!(r, r.isOpen),
          ),
        ],
      ),
    );
  }
}
