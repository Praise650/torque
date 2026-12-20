import 'package:flutter/material.dart';

import '../theme/torque_theme.dart';
import '../theme/tokens.dart';

/// Small text action next to a heading ("Schedule", "+ Add"). The label stays
/// small; the tappable area is at least 48 x 48.
class TorqueLink extends StatelessWidget {
  const TorqueLink(this.label, {super.key, required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    button: true,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(TorqueRadius.sm),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
        child: Center(
          widthFactor: 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              label,
              style: TorqueText.body(
                13,
                weight: FontWeight.w600,
                color: TorqueColors.accent700,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
