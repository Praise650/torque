import 'package:flutter/material.dart';

import '../theme/torque_theme.dart';
import '../theme/tokens.dart';

/// Rounded surface container. Defaults: surface fill, 28px radius.
class TorqueCard extends StatelessWidget {
  const TorqueCard({
    super.key,
    required this.child,
    this.color = TorqueColors.surface,
    this.radius = TorqueRadius.lg,
    this.padding = const EdgeInsets.all(18),
    this.borderColor,
    this.onTap,
  });

  final Widget child;
  final Color color;
  final double radius;
  final EdgeInsetsGeometry padding;
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: borderColor == null ? BorderSide.none : BorderSide(color: borderColor!),
    );
    return Material(
      color: color,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(onTap: onTap, child: Padding(padding: padding, child: child)),
    );
  }
}

/// Uppercase section label. Use [urgent] for accent-700 instead of neutral-700.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.urgent = false});

  final String text;
  final bool urgent;

  @override
  Widget build(BuildContext context) => Text(
        text.toUpperCase(),
        style: TorqueText.label(
          color: urgent ? TorqueColors.accent700 : TorqueColors.neutral700,
        ),
      );
}
