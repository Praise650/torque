import 'package:flutter/material.dart';

import '../theme/torque_theme.dart';
import '../theme/tokens.dart';
import 'torque_icon.dart';

enum TorqueTagKind { accent, accent2, neutral, outline }

class TorqueTag extends StatelessWidget {
  const TorqueTag(this.label, {super.key, this.kind = TorqueTagKind.neutral, this.icon});

  final String label;
  final TorqueTagKind kind;
  final TorqueIconData? icon;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (kind) {
      TorqueTagKind.accent => (TorqueColors.accent100, TorqueColors.accent800),
      TorqueTagKind.accent2 => (
        TorqueColors.accent2_100,
        TorqueColors.accent2_800,
      ),
      TorqueTagKind.neutral => (
        TorqueColors.neutral100,
        TorqueColors.neutral800,
      ),
      TorqueTagKind.outline => (Colors.transparent, TorqueColors.accent700),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(TorqueRadius.pill),
        border: kind == TorqueTagKind.outline
            ? Border.all(color: TorqueColors.accent700)
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            TorqueIcon(icon!, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          // Flexible: a long label wraps instead of overflowing at large text sizes.
          Flexible(
            child: Text(
              label,
              style: TorqueText.body(
                11,
                weight: FontWeight.w600,
                color: fg,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
