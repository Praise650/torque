import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// 8px pill progress bar. [value] is the fraction used; values above 1 fill
/// the track (e.g. an item at 106% shows full).
class TorqueProgressBar extends StatelessWidget {
  const TorqueProgressBar({
    super.key,
    required this.value,
    required this.status,
    this.height = 8,
    this.trackColor = TorqueColors.bg,
  });

  final double value;
  final TorqueStatus status;
  final double height;
  final Color trackColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Progress',
      value: '${(value * 100).round()}% used',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(TorqueRadius.pill),
        child: Container(
          height: height,
          color: trackColor,
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: value.clamp(0.0, 1.0),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: status.color,
                borderRadius: BorderRadius.circular(TorqueRadius.pill),
              ),
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
  }
}
