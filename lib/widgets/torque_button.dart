import 'package:flutter/material.dart';

import '../theme/torque_theme.dart';
import '../theme/tokens.dart';
import 'torque_icon.dart';

enum TorqueButtonKind { primary, secondary, ghost }

/// Pill button. Label is Caprasimo; primary darkens to accent-600 on press.
class TorqueButton extends StatelessWidget {
  const TorqueButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = TorqueButtonKind.primary,
    this.icon,
    this.height = 44,
    this.fontSize = 15,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final TorqueButtonKind kind;
  final TorqueIconData? icon;
  final double height;
  final double fontSize;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final fg = switch (kind) {
      TorqueButtonKind.primary => TorqueColors.bg,
      TorqueButtonKind.secondary => TorqueColors.text,
      TorqueButtonKind.ghost => TorqueColors.accent700,
    };
    final style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(expand ? double.infinity : 0, height)),
      padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 22)),
      elevation: const WidgetStatePropertyAll(0),
      shape: WidgetStatePropertyAll(StadiumBorder(
        side: kind == TorqueButtonKind.secondary
            ? BorderSide(color: TorqueColors.divider)
            : BorderSide.none,
      )),
      foregroundColor: WidgetStatePropertyAll(fg),
      textStyle: WidgetStatePropertyAll(TorqueText.heading(fontSize, color: fg)),
      backgroundColor: WidgetStateProperty.resolveWith((s) {
        if (kind != TorqueButtonKind.primary) return Colors.transparent;
        if (s.contains(WidgetState.pressed)) return TorqueColors.accent700;
        return TorqueColors.accentFill;
      }),
      overlayColor: WidgetStatePropertyAll(
        (kind == TorqueButtonKind.primary
                ? TorqueColors.bg
                : TorqueColors.accent700)
            .withValues(alpha: .10),
      ),
    );
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          TorqueIcon(icon!, size: 20),
          const SizedBox(width: 6),
        ],
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    );
    return TextButton(onPressed: onPressed, style: style, child: child);
  }
}

/// Circular icon button (48px by default, the minimum comfortable tap target).
class TorqueIconButton extends StatelessWidget {
  const TorqueIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.primary = false,
    this.size = 48,
    this.showDot = false,
    this.tooltip,
  });

  final TorqueIconData icon;
  final VoidCallback? onPressed;
  final bool primary;
  final double size;
  final bool showDot;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final button = SizedBox(
      width: size,
      height: size,
      child: Material(
        color: primary ? TorqueColors.accentFill : Colors.transparent,
        shape: CircleBorder(
          side: primary ? BorderSide.none : BorderSide(color: TorqueColors.divider),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: TorqueIcon(
            icon,
            size: 20,
            color: primary ? TorqueColors.bg : TorqueColors.text,
          ),
        ),
      ),
    );
    return Tooltip(
      message: tooltip ?? '',
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          button,
          if (showDot)
            Positioned(
              top: 2,
              right: 2,
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: TorqueColors.accent,
                  shape: BoxShape.circle,
                  border: Border.all(color: TorqueColors.bg, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
