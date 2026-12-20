import 'package:flutter/material.dart';

/// Design tokens from the "Organic" system (torque_design_docs/styles.css).
abstract final class TorqueColors {
  static const bg = Color(0xFFF5EAD8);
  static const surface = Color(0xFFEBDDC5);
  static const text = Color(0xFF201E1D);
  static const accent = Color(0xFFC67139);
  static const accent2 = Color(0xFF7A8A5E);

  /// Fills that carry text. [accent] and [accent2] give only 3:1 against cream
  /// or white text, below the 4.5:1 WCAG AA needs for normal-size text, so
  /// buttons, selected segments and labelled pins use these darker same-hue
  /// versions. Decoration (dots, bars, circles) keeps the original brand colors.
  static const accentFill = Color(0xFF92532A);
  static const accent2Fill = Color(0xFF5C6847);
  static final divider = text.withValues(alpha: .16);

  static const neutral100 = Color(0xFFF9F4ED);
  static const neutral200 = Color(0xFFEEE7DB);
  static const neutral300 = Color(0xFFDCD3C4);
  static const neutral400 = Color(0xFFC0B6A5);
  static const neutral500 = Color(0xFFA19786);
  static const neutral600 = Color(0xFF82796A);
  static const neutral700 = Color(0xFF645C50);
  static const neutral800 = Color(0xFF474238);
  static const neutral900 = Color(0xFF2E2B25);

  static const accent100 = Color(0xFFFFF2EB);
  static const accent200 = Color(0xFFFFE1D0);
  static const accent300 = Color(0xFFFFC6A5);
  static const accent400 = Color(0xFFF6A06B);
  static const accent500 = Color(0xFFD67F48);
  static const accent600 = Color(0xFFB2622D);
  static const accent700 = Color(0xFF8C491A);
  static const accent800 = Color(0xFF643312);
  static const accent900 = Color(0xFF402310);

  static const accent2_100 = Color(0xFFF0FAE1);
  static const accent2_200 = Color(0xFFE1EECC);
  static const accent2_300 = Color(0xFFCCDBB2);
  static const accent2_400 = Color(0xFFAEBF92);
  static const accent2_500 = Color(0xFF8FA073);
  static const accent2_600 = Color(0xFF728157);
  static const accent2_700 = Color(0xFF56633F);
  static const accent2_800 = Color(0xFF3D472B);
  static const accent2_900 = Color(0xFF272E1B);
}

abstract final class TorqueSpace {
  static const s1 = 4.4;
  static const s2 = 8.8;
  static const s3 = 13.2;
  static const s4 = 17.6;
  static const s6 = 26.4;
  static const s8 = 35.2;

  /// Horizontal screen padding and vertical gap between blocks.
  static const screenX = 20.0;
  static const blockGap = 14.0;
}

abstract final class TorqueRadius {
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 28.0;
  static const row = 24.0;
  static const tile = 20.0;
  static const hero = 36.0;
  static const pill = 999.0;
}

abstract final class TorqueShadows {
  static const _ink = Color(0xFF2E2B25);
  static final sm = [
    BoxShadow(color: _ink.withValues(alpha: .14), blurRadius: 2, offset: const Offset(0, 1)),
  ];
  static final md = [
    BoxShadow(color: _ink.withValues(alpha: .16), blurRadius: 10, offset: const Offset(0, 3)),
  ];
  static final lg = [
    BoxShadow(color: _ink.withValues(alpha: .22), blurRadius: 32, offset: const Offset(0, 12)),
  ];
}

/// Service status, derived from remaining distance/time.
enum TorqueStatus { overdue, soon, ok }

extension TorqueStatusColors on TorqueStatus {
  Color get color => switch (this) {
        TorqueStatus.overdue => TorqueColors.accent,
        TorqueStatus.soon => TorqueColors.accent400,
        TorqueStatus.ok => TorqueColors.accent2,
      };
}
