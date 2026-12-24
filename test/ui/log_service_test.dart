import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/format.dart';
import 'package:torque/ui/schedule/schedule_screen.dart';

import '../fakes/in_memory_repositories.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  test('parseWholeNumber', () {
    expect(parseWholeNumber('41,200'), 41200);
    expect(parseWholeNumber(' 5 000 '), 5000);
    expect(parseWholeNumber(''), isNull);
    expect(parseWholeNumber('12.5'), isNull);
    expect(parseWholeNumber('-3'), isNull);
  });

  test('parseCostCents', () {
    expect(parseCostCents('89'), 8900);
    expect(parseCostCents('89.5'), 8950);
    expect(parseCostCents(r'$1,234.05'), 123405);
    expect(parseCostCents(''), isNull);
    expect(parseCostCents('89.999'), isNull);
    expect(parseCostCents('-5'), isNull);
    expect(parseCostCents('abc'), isNull);
  });

  Widget app() => AppScope(
    repositories: InMemoryRepositories(data),
    child: MaterialApp(
      theme: buildTorqueTheme(),
      home: const AppShell(pages: {ShellTab.schedule: ScheduleScreen()}),
    ),
  );

  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
  }

  Future<void> openFromOverdue(WidgetTester t) async {
    t.view.physicalSize = const Size(390, 1800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(app());
    await settle(t);
    await t.tap(find.text('Schedule').last);
    await settle(t);
    await t.tap(find.text('Log as done'));
    await settle(t);
  }

  testWidgets(
    '"Log as done" opens the form with that item checked and logs it',
    (t) async {
      await openFromOverdue(t);

      expect(find.text('Log service'), findsOneWidget);
      expect(find.text('Log 1 service'), findsOneWidget);
      expect(find.text('41,200'), findsOneWidget); // odometer prefilled

      await t.enterText(
        find.widgetWithText(TextField, r'Total cost (optional)'),
        '89.50',
      );
      await t.tap(find.text('Log 1 service'));
      await settle(t);

      // Back on Schedule; the oil change is no longer overdue.
      expect(find.text('Log service'), findsNothing);
      expect(find.text('Log as done'), findsNothing);

      await t.tap(find.text('History'));
      await t.pump();
      expect(find.text(r'$89.50'), findsOneWidget);
      expect(find.text('DIY'), findsWidgets);
    },
  );

  testWidgets('shop requires a name; bad odometer is rejected', (t) async {
    await openFromOverdue(t);

    await t.tap(find.text('Shop'));
    await t.pump();
    await t.tap(find.text('Log 1 service'));
    await t.pump();
    expect(find.text('Enter the shop name, or choose DIY.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, r'Odometer (mi)'), 'abc');
    await t.tap(find.text('Log 1 service'));
    await t.pump();
    expect(
      find.text('Enter the odometer reading as a whole number.'),
      findsOneWidget,
    );
    expect(
      find.text('Log service'),
      findsOneWidget,
    ); // still open, nothing saved
  });

  testWidgets('unchecking everything disables the button', (t) async {
    await openFromOverdue(t);
    await t.tap(find.text('Engine oil & filter').last);
    await t.pump();
    expect(find.text('Select what was done'), findsOneWidget);
    final button = t.widget<TextButton>(
      find.ancestor(
        of: find.text('Select what was done'),
        matching: find.byType(TextButton),
      ),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('"+" opens the form with nothing selected', (t) async {
    t.view.physicalSize = const Size(390, 1800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(app());
    await settle(t);
    await t.tap(find.text('Schedule').last);
    await settle(t);
    await t.tap(find.byTooltip('Log service'));
    await settle(t);
    expect(find.text('Select what was done'), findsOneWidget);
  });

  group('checks before saving', () {
    Finder mileage() => find.widgetWithText(TextField, 'Odometer (mi)');

    testWidgets(
      'an odometer far below the last reading warns, then saves on a second tap',
      (t) async {
        await openFromOverdue(t);

        await t.enterText(mileage(), '39,600');
        await t.tap(find.text('Log 1 service'));
        await settle(t);

        // Nothing saved yet; the form explains why.
        expect(find.text('Log service'), findsOneWidget);
        expect(find.text('Check this'), findsOneWidget);
        expect(
          find.textContaining('lower than your 41,200 mi reading'),
          findsOneWidget,
        );
        expect(find.text('Save anyway'), findsOneWidget);

        await t.tap(find.text('Save anyway'));
        await settle(t);
        expect(find.text('Log service'), findsNothing);
      },
    );

    testWidgets('editing the form after a warning asks again', (t) async {
      await openFromOverdue(t);

      await t.enterText(mileage(), '39,600');
      await t.tap(find.text('Log 1 service'));
      await settle(t);
      expect(find.text('Save anyway'), findsOneWidget);

      await t.enterText(mileage(), '39,000');
      await settle(t);
      expect(find.text('Save anyway'), findsNothing);
      expect(find.text('Log 1 service'), findsOneWidget);
      expect(find.text('Check this'), findsNothing);
    });

    testWidgets('an extra digit is caught before the odometer moves', (
      t,
    ) async {
      await openFromOverdue(t);

      await t.enterText(mileage(), '412,000');
      await t.tap(find.text('Log 1 service'));
      await settle(t);

      expect(find.text('Log service'), findsOneWidget);
      expect(find.textContaining('Check for an extra digit'), findsOneWidget);
    });

    testWidgets('a good reading saves straight away with no warning', (
      t,
    ) async {
      await openFromOverdue(t);

      await t.enterText(mileage(), '41,300');
      await t.tap(find.text('Log 1 service'));
      await settle(t);

      expect(find.text('Check this'), findsNothing);
      expect(find.text('Log service'), findsNothing);
    });
  });
}
