import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torque/theme/tokens.dart';

double _channel(double c) => c <= .03928 ? c / 12.92 : math.pow((c + .055) / 1.055, 2.4).toDouble();

double _luminance(Color c) => .2126 * _channel(c.r) + .7152 * _channel(c.g) + .0722 * _channel(c.b);

/// WCAG contrast ratio, 1 to 21.
double contrast(Color a, Color b) {
  final la = _luminance(a), lb = _luminance(b);
  return (math.max(la, lb) + .05) / (math.min(la, lb) + .05);
}

void main() {
  test('contrast() matches known values', () {
    expect(contrast(Colors.black, Colors.white), closeTo(21, .01));
    expect(contrast(Colors.white, Colors.white), closeTo(1, .001));
  });

  // Every text and background pair the app uses for normal-size text. Needs
  // 4.5:1 (WCAG AA). Add a row when a new pairing appears.
  final text = <String, (Color, Color)>{
    'body on page': (TorqueColors.text, TorqueColors.bg),
    'body on card': (TorqueColors.text, TorqueColors.surface),
    'body on row': (TorqueColors.text, TorqueColors.neutral100),
    'muted on page': (TorqueColors.neutral700, TorqueColors.bg),
    'muted on card': (TorqueColors.neutral700, TorqueColors.surface),
    'muted on row': (TorqueColors.neutral700, TorqueColors.neutral100),
    'link on page': (TorqueColors.accent700, TorqueColors.bg),
    'link on row': (TorqueColors.accent700, TorqueColors.neutral100),
    'primary button / selected segment': (TorqueColors.bg, TorqueColors.accentFill),
    'white on accent fill': (Colors.white, TorqueColors.accentFill),
    'bus badge / done step': (Colors.white, TorqueColors.accent2Fill),
    'cream on sage fill': (TorqueColors.bg, TorqueColors.accent2Fill),
    'cream on dealer pin': (TorqueColors.bg, TorqueColors.text),
    'accent tag': (TorqueColors.accent800, TorqueColors.accent100),
    'sage tag': (TorqueColors.accent2_800, TorqueColors.accent2_100),
    'neutral tag': (TorqueColors.neutral800, TorqueColors.neutral100),
    'urgent label': (TorqueColors.accent700, TorqueColors.accent200),
    'transit card title': (TorqueColors.accent2_900, TorqueColors.accent2_100),
    'transit card body': (TorqueColors.accent2_800, TorqueColors.accent2_100),
  };

  text.forEach((name, pair) {
    test('$name has at least 4.5:1', () {
      expect(contrast(pair.$1, pair.$2), greaterThanOrEqualTo(4.5));
    });
  });

  test('the brand fills stay close to the design colors', () {
    // accentFill/accent2Fill are darker, same-hue stand-ins for accent/accent2
    // where text sits on top. If these fail, someone changed the hue.
    double hue(Color c) => HSLColor.fromColor(c).hue;
    expect((hue(TorqueColors.accentFill) - hue(TorqueColors.accent)).abs(), lessThan(5));
    expect((hue(TorqueColors.accent2Fill) - hue(TorqueColors.accent2)).abs(), lessThan(5));
  });
}
