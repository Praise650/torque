import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/theme/torque_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // With runtime fetching off, a font that is not bundled throws, so this
  // fails if an asset is missing or misnamed and the app would need network.
  test('every weight the app uses loads from bundled assets', () async {
    GoogleFonts.config.allowRuntimeFetching = false;
    final styles = [
      TorqueText.heading(22),
      for (final w in [
        FontWeight.w400,
        FontWeight.w500,
        FontWeight.w600,
        FontWeight.w700,
        FontWeight.w800,
      ])
        TorqueText.body(14, weight: w),
    ];
    expect(styles, isNotEmpty);
    await expectLater(GoogleFonts.pendingFonts(), completes);
  });
}
