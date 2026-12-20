import 'package:flutter/material.dart';

import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import 'map_places.dart';

/// Marker for a [MapPlace]: a pill with its label, or a round badge for a bus stop.
class MapPin extends StatelessWidget {
  const MapPin({
    super.key,
    required this.place,
    required this.selected,
    required this.onTap,
  });

  final MapPlace place;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isStop = place.kind == PlaceKind.busStop;
    final bg = switch (place.kind) {
      PlaceKind.service => TorqueColors.accentFill,
      PlaceKind.dealer => TorqueColors.text,
      PlaceKind.busStop => TorqueColors.accent2Fill,
      PlaceKind.evCharging => TorqueColors.accent2_700,
    };
    final fg = isStop ? Colors.white : TorqueColors.bg;
    final ring = selected
        ? Border.all(color: TorqueColors.bg, width: 2.5)
        : null;
    final label = TorqueText.body(
      isStop ? 11 : 12,
      weight: FontWeight.w700,
      color: fg,
      height: 1.2,
    );

    return Semantics(
      button: true,
      selected: selected,
      excludeSemantics: true,
      label: isStop ? 'Bus stop ${place.name}' : place.name,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedScale(
          scale: selected ? 1.08 : 1,
          duration: const Duration(milliseconds: 120),
          child: isStop
              ? Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: bg,
                    shape: BoxShape.circle,
                    border: ring,
                    boxShadow: TorqueShadows.md,
                  ),
                  child: Text(place.markerLabel, style: label),
                )
              : Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(TorqueRadius.pill),
                    border: ring,
                    boxShadow: TorqueShadows.md,
                  ),
                  child: Text(place.markerLabel, style: label),
                ),
        ),
      ),
    );
  }
}
