import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_gate.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/garage/garage_screen.dart';
import 'package:torque/ui/welcome/welcome_screen.dart';

import '../fakes/in_memory_repositories.dart';

class _Decoder implements VinDecoder {
  @override
  Future<VinDecodeResult> decode(String vin) async => const VinDecoded(DecodedVehicle(
        year: 2019,
        make: 'Mazda',
        model: 'MX-5',
        powertrain: Powertrain.gas,
      ));
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  testWidgets('shows the pitch and starts the flow', (t) async {
    var taps = 0;
    await t.pumpWidget(MaterialApp(
      theme: buildTorqueTheme(),
      home: WelcomeScreen(onAddVehicle: () => taps++),
    ));
    expect(find.text('Every interval. Every part. Logged.'), findsOneWidget);
    expect(find.textContaining('see recalls for your model'), findsOneWidget);
    expect(find.text('I already have an account'), findsNothing); // no accounts yet

    await t.tap(find.text('Add your first vehicle'));
    expect(taps, 1);
  });

  testWidgets('fits a short screen and large text by scrolling', (t) async {
    t.view.physicalSize = const Size(320, 560);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(MaterialApp(
      theme: buildTorqueTheme(),
      home: MediaQuery(
        data: const MediaQueryData(size: Size(320, 560), textScaler: TextScaler.linear(1.5)),
        child: const WelcomeScreen(),
      ),
    ));
    expect(t.takeException(), isNull); // no overflow
    await t.scrollUntilVisible(find.text('Add your first vehicle'), 50, scrollable: find.byType(Scrollable).first);
    expect(find.text('Add your first vehicle'), findsOneWidget);
  });

  Widget gated(InMemoryRepositories repos) => AppScope(
        repositories: repos,
        vinDecoder: _Decoder(),
        child: MaterialApp(
          theme: buildTorqueTheme(),
          home: AppGate(shell: AppShell(pages: {ShellTab.garage: GarageScreen(now: () => data.today)})),
        ),
      );

  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
  }

  testWidgets('first run shows Welcome; adding a vehicle moves into the app', (t) async {
    t.view.physicalSize = const Size(390, 1800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(gated(InMemoryRepositories.empty()));
    await settle(t);

    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(find.byType(AppShell), findsNothing);

    await t.tap(find.text('Add your first vehicle'));
    await t.pumpAndSettle();
    expect(find.text('Enter your VIN'), findsOneWidget);

    // Closing the flow returns to Welcome.
    await t.tap(find.byTooltip('Close'));
    await t.pumpAndSettle();
    expect(find.byType(WelcomeScreen), findsOneWidget);

    await t.tap(find.text('Add your first vehicle'));
    await t.pumpAndSettle();
    await t.enterText(find.widgetWithText(TextField, 'VIN'), 'JM1NDAM75K0301842');
    await t.pump();
    await t.tap(find.text('Decode VIN'));
    await t.pumpAndSettle();
    await t.enterText(find.widgetWithText(TextField, ''), '1200');
    await t.tap(find.text('Add vehicle'));
    await t.pumpAndSettle();

    expect(find.byType(WelcomeScreen), findsNothing);
    expect(find.byType(AppShell), findsOneWidget);
    expect(find.text('1,200'), findsOneWidget);
  });

  testWidgets('a returning user goes straight to the app', (t) async {
    await t.pumpWidget(gated(InMemoryRepositories(data)));
    await settle(t);
    expect(find.byType(WelcomeScreen), findsNothing);
    expect(find.byType(AppShell), findsOneWidget);
  });

  testWidgets('shows nothing until the first read completes, never a flash of Welcome', (t) async {
    await t.pumpWidget(gated(InMemoryRepositories(data)));
    // No pumps yet: cubits have not emitted.
    expect(find.byType(WelcomeScreen), findsNothing);
  });

  testWidgets('a user with no vehicles sees the empty garage, not Welcome', (t) async {
    final repos = InMemoryRepositories(data);
    for (final v in data.vehicles) {
      await repos.vehicles.delete(v.id);
    }
    await t.pumpWidget(gated(repos));
    await settle(t);
    expect(find.byType(WelcomeScreen), findsNothing);
    expect(find.text('Your garage is empty'), findsOneWidget);
  });
}

