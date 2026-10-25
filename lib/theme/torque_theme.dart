import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'tokens.dart';

abstract final class TorqueText {
  static TextStyle heading(double size, {Color color = TorqueColors.text}) =>
      GoogleFonts.caprasimo(
        fontSize: size,
        height: 1.12,
        letterSpacing: -0.015 * size,
        color: color,
      );

  static TextStyle body(
    double size, {
    FontWeight weight = FontWeight.w400,
    Color color = TorqueColors.text,
    double height = 1.55,
  }) =>
      GoogleFonts.figtree(fontSize: size, fontWeight: weight, color: color, height: height);

  /// Section label: Figtree 600, 11px, uppercase, .1em tracking.
  static TextStyle label({Color color = TorqueColors.neutral700}) =>
      body(11, weight: FontWeight.w600, color: color, height: 1.2)
          .copyWith(letterSpacing: 1.1);

  /// VINs and part numbers only.
  static const mono = TextStyle(fontFamily: 'monospace', fontFamilyFallback: ['Menlo', 'ui-monospace']);

  static const tabular = TextStyle(fontFeatures: [FontFeature.tabularFigures()]);
}

ThemeData buildTorqueTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: TorqueColors.accent,
    brightness: Brightness.light,
  ).copyWith(
    primary: TorqueColors.accent,
    onPrimary: TorqueColors.bg,
    secondary: TorqueColors.accent2,
    surface: TorqueColors.bg,
    onSurface: TorqueColors.text,
    surfaceContainer: TorqueColors.surface,
    outline: TorqueColors.divider,
  );

  final bodyTheme = GoogleFonts.figtreeTextTheme(
    ThemeData.light().textTheme.apply(
          bodyColor: TorqueColors.text,
          displayColor: TorqueColors.text,
        ),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: TorqueColors.bg,
    textTheme: bodyTheme.copyWith(
      displayLarge: TorqueText.heading(44),
      headlineLarge: TorqueText.heading(38),
      headlineMedium: TorqueText.heading(30),
      headlineSmall: TorqueText.heading(28),
      titleLarge: TorqueText.heading(22),
      titleMedium: TorqueText.heading(20),
    ),
    dividerColor: TorqueColors.divider,
    splashFactory: InkRipple.splashFactory,
    focusColor: TorqueColors.accent.withValues(alpha: .12),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: TorqueColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: _pillBorder(TorqueColors.divider),
      enabledBorder: _pillBorder(TorqueColors.divider),
      focusedBorder: _pillBorder(TorqueColors.accent, width: 2),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: const WidgetStatePropertyAll(Colors.white),
      trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? TorqueColors.accent2 : TorqueColors.neutral300),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
  );
}

OutlineInputBorder _pillBorder(Color color, {double width = 1}) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(TorqueRadius.pill),
      borderSide: BorderSide(color: color, width: width),
    );
