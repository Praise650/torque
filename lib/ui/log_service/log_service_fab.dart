import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../state/garage_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import 'log_service_page.dart';
import '../../widgets/torque_icon.dart';

/// Android's extended "Log service" button. Hidden until there is a vehicle
/// to log against.
class LogServiceFab extends StatelessWidget {
  const LogServiceFab({super.key});

  @override
  Widget build(BuildContext context) {
    if (context.watch<GarageCubit>().state.selected == null) return const SizedBox.shrink();
    return FloatingActionButton.extended(
      heroTag: null,
      onPressed: () => showLogService(context),
      backgroundColor: TorqueColors.accentFill,
      foregroundColor: TorqueColors.bg,
      elevation: 3,
      highlightElevation: 3,
      extendedPadding: const EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      icon: const TorqueIcon(TorqueIcons.plus, size: 20),
      label: Text(
        'Log service',
        style: TorqueText.heading(15, color: TorqueColors.bg),
      ),
    );
  }
}
