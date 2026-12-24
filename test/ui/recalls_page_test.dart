import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/recalls/recalls_page.dart';

void main() {
  Future<void> pump(WidgetTester t, RecallsView view) => t.pumpWidget(MaterialApp(theme: buildTorqueTheme(), home: view));

  const open = Recall(campaignId: '24V695000', vehicleId: 'v', summary: 'Air bag software.', remedy: 'Update.', parkIt: true);

  testWidgets('shows campaigns, the model-only caveat and marks one done', (t) async {
    Recall? marked;
    bool? value;
    await pump(t, RecallsView(
      vehicleName: '2020 Mazda MX-5',
      vin: 'VIN',
      recalls: const [open],
      checkedAt: DateTime(2026, 10, 8),
      onResolved: (r, v) => (marked, value) = (r, v),
    ));
    expect(find.text('NHTSA 24V-695'), findsOneWidget);
    expect(find.textContaining('may not apply to your car'), findsOneWidget);
    expect(find.textContaining('not driving'), findsOneWidget);
    expect(find.text('Last checked Oct 8, 2026.'), findsOneWidget);
    await t.scrollUntilVisible(find.text('Mark as done'), 200);
    await t.tap(find.text('Mark as done'));
    expect((marked, value), (open, true));
  });

  testWidgets('never claims there are no recalls', (t) async {
    await pump(t, const RecallsView(vehicleName: 'Car', vin: 'VIN', recalls: [], failed: true));
    expect(find.text('Couldn’t check. Not checked yet.'), findsOneWidget);
    expect(find.textContaining('Nothing found'), findsNothing);

    await pump(t, RecallsView(vehicleName: 'Car', vin: 'VIN', recalls: const [], checkedAt: DateTime(2026, 10, 8)));
    expect(find.textContaining('check your VIN to be sure'), findsOneWidget);
  });

  testWidgets('copies the VIN', (t) async {
    final calls = <Object?>[];
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (c) async {
      if (c.method == 'Clipboard.setData') calls.add(c.arguments);
      return null;
    });
    await pump(t, const RecallsView(vehicleName: 'Car', vin: 'JM1', recalls: []));
    await t.tap(find.text('Copy VIN'));
    await t.pump();
    expect(calls, [{'text': 'JM1'}]);
    expect(find.text('VIN copied'), findsOneWidget);
  });
}
