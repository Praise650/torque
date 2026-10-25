import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/theme/tokens.dart';
import 'package:torque/widgets/torque_button.dart';
import 'package:torque/widgets/torque_progress_bar.dart';
import 'package:torque/widgets/torque_segmented.dart';
import 'package:torque/widgets/torque_tag.dart';

Widget _wrap(Widget child) => MaterialApp(theme: buildTorqueTheme(), home: Scaffold(body: child));

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('shell switches tabs', (tester) async {
    await tester.pumpWidget(_wrap(const AppShell()));
    expect(find.text('Garage'), findsWidgets);
    await tester.tap(find.text('Profile').last);
    await tester.pump();
    expect(find.text('Profile'), findsWidgets);
  });

  testWidgets('primary button fires onPressed', (tester) async {
    var taps = 0;
    await tester.pumpWidget(_wrap(TorqueButton(label: 'Log as done', onPressed: () => taps++)));
    await tester.tap(find.text('Log as done'));
    expect(taps, 1);
  });

  testWidgets('segmented control reports selection', (tester) async {
    var value = 'a';
    await tester.pumpWidget(_wrap(StatefulBuilder(
      builder: (_, set) => TorqueSegmented<String>(
        options: const {'a': 'Upcoming', 'b': 'History'},
        value: value,
        onChanged: (v) => set(() => value = v),
      ),
    )));
    await tester.tap(find.text('History'));
    expect(value, 'b');
  });

  testWidgets('tag and progress bar render', (tester) async {
    await tester.pumpWidget(_wrap(const Column(children: [
      TorqueTag('Overdue', kind: TorqueTagKind.accent),
      TorqueProgressBar(value: 1.06, status: TorqueStatus.overdue),
    ])));
    expect(find.text('Overdue'), findsOneWidget);
  });
}
