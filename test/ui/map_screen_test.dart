import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/map/map_screen.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> pump(WidgetTester t, {ValueChanged<dynamic>? onBook}) async {
    t.view.physicalSize = const Size(390, 844);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(
      MaterialApp(
        theme: buildTorqueTheme(),
        home: Scaffold(body: MapScreen(onBook: onBook)),
      ),
    );
  }

  testWidgets('shows the shop sheet with transit card and booking', (t) async {
    final handle = t.ensureSemantics();
    await pump(t);
    expect(find.text('Apex Auto Service'), findsOneWidget);
    expect(find.text('Getting home after drop-off'), findsOneWidget);
    expect(find.text('Book Thu 8:00'), findsOneWidget);
    // Service filter only: dealer hidden, but the shop's bus stop stays as context.
    expect(find.text('Mazda dealer'), findsNothing);
    expect(find.bySemanticsLabel('Bus stop Elm & 3rd'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('filters add pins and selecting a pin swaps the sheet', (
    t,
  ) async {
    await pump(t);
    await t.tap(find.text('Dealers'));
    await t.pump();
    await t.tap(find.text('Mazda dealer'));
    await t.pump();
    expect(
      find.text('Franchise dealer · Recalls and warranty · 3.4 mi'),
      findsOneWidget,
    );
    expect(find.text('Getting home after drop-off'), findsNothing);
  });

  testWidgets('search narrows pins and shows an empty state', (t) async {
    await pump(t);
    await t.enterText(find.byType(TextField), 'zzz');
    await t.pump();
    expect(find.textContaining('Nothing matches'), findsOneWidget);
  });

  testWidgets(
    'tapping the bus stop pin shows the stop and keeps it on the map',
    (t) async {
      await pump(t);
      await t.tap(find.text('14').first);
      await t.pump();
      expect(find.text('Elm & 3rd'), findsOneWidget);
      expect(find.text('Book Thu 8:00'), findsNothing);
      expect(find.text('14'), findsOneWidget);
    },
  );
}
