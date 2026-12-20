import 'package:flutter/material.dart';

import '../theme/torque_theme.dart';
import '../theme/tokens.dart';

/// Pill segmented control; the selected segment is filled with accent.
class TorqueSegmented<T> extends StatelessWidget {
  const TorqueSegmented({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    this.expand = true,
    this.segmentPadding = 14,
  });

  final Map<T, String> options;
  final T value;
  final ValueChanged<T> onChanged;
  final bool expand;

  /// Horizontal padding inside each segment.
  final double segmentPadding;

  @override
  Widget build(BuildContext context) {
    final segments = [
      for (final e in options.entries)
        _segment(e.key, e.value, selected: e.key == value),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(TorqueRadius.pill),
        border: Border.all(color: TorqueColors.divider),
      ),
      child: expand
          ? Row(children: [for (final s in segments) Expanded(child: s)])
          // Wraps onto a second line instead of overflowing at large text sizes.
          : Wrap(children: segments),
    );
  }

  Widget _segment(T key, String label, {required bool selected}) {
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged(key),
        // The whole 48 px row is the tap target; the pill inside is 40 px.
        child: SizedBox(
          height: 48,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              height: 40,
              padding: EdgeInsets.symmetric(horizontal: segmentPadding),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? TorqueColors.accentFill : Colors.transparent,
                borderRadius: BorderRadius.circular(TorqueRadius.pill),
              ),
              child: Text(
                label,
                style: TorqueText.body(
                  13,
                  weight: FontWeight.w600,
                  color: selected ? TorqueColors.bg : TorqueColors.text,
                  height: 1.2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
