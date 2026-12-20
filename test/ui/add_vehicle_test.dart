import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/state/garage_cubit.dart';
import 'package:torque/state/schedule_cubit.dart';
import 'package:torque/state/user_cubit.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/garage/garage_screen.dart';
import 'package:torque/ui/profile/profile_screen.dart';

import '../fakes/in_memory_repositories.dart';

class FakeDecoder implements VinDecoder {
  FakeDecoder(this.result);

  VinDecodeResult result;
  final requested = <String>[];

  @override
  Future<VinDecodeResult> decode(String vin) async {
    requested.add(vin);
    return result;
  }
}

const mx5 = DecodedVehicle(
  year: 2019,
  make: 'Mazda',
  model: 'MX-5 Miata RF',
  trim: 'Grand Touring',
  powertrain: Powertrain.gas,
  engine: '2.0L I4',
  output: '181 hp',
  transmission: 'Manual/Standard',
);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();
  const vin = 'JM1NDAM75K0301842';

  late FakeDecoder decoder;
  late InMemoryRepositories repos;

  Future<void> open(WidgetTester t, {InMemoryRepositories? with_, VinDecodeResult? result}) async {
    t.view.physicalSize = const Size(390, 1800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    repos = with_ ?? InMemoryRepositories.empty();
    decoder = FakeDecoder(result ?? const VinDecoded(mx5));
    await t.pumpWidget(AppScope(
      repositories: repos,
      vinDecoder: decoder,
      child: MaterialApp(
        theme: buildTorqueTheme(),
        home: AppShell(pages: {
          ShellTab.garage: GarageScreen(now: () => data.today),
          ShellTab.profile: const ProfileScreen(),
        }),
      ),
    ));
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
  }

  Future<void> startFlow(WidgetTester t) async {
    await t.tap(find.text('Add a vehicle'));
    await t.pumpAndSettle();
  }

  Future<void> enterVin(WidgetTester t, String text) async {
    await t.enterText(find.widgetWithText(TextField, 'VIN'), text);
    await t.pump();
  }

  testWidgets('first run: decode, confirm, and the garage, user and schedule are created', (t) async {
    await open(t);
    await startFlow(t);

    expect(find.text('Step 1 of 2'), findsOneWidget);
    // Decode stays disabled until the VIN is plausible.
    final decodeButton = find.ancestor(of: find.text('Decode VIN'), matching: find.byType(TextButton));
    expect(t.widget<TextButton>(decodeButton).onPressed, isNull);
    await enterVin(t, 'jm1-ndam-75k0-301842'); // pasted with dashes, lowercase
    expect(t.widget<TextButton>(decodeButton).onPressed, isNotNull);

    await t.tap(find.text('Decode VIN'));
    await t.pumpAndSettle();
    expect(decoder.requested, [vin]); // normalized before the lookup

    expect(find.text('Step 2 of 2'), findsOneWidget);
    expect(find.text('2019 Mazda MX-5 Miata RF'), findsOneWidget);
    expect(find.text('Grand Touring'), findsOneWidget);
    expect(find.text('2.0L I4'), findsOneWidget);
    expect(find.text('181 hp'), findsOneWidget);
    expect(find.text('Manual entry'), findsOneWidget);

    // Odometer is required.
    await t.tap(find.text('Add vehicle'));
    await t.pump();
    expect(find.text('Enter the odometer reading as a whole number.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, ''), '48,214');
    await t.tap(find.text('Add vehicle'));
    await t.pumpAndSettle();

    // Back on the garage with the new vehicle selected.
    expect(find.text('Step 2 of 2'), findsNothing);
    expect(find.text('48,214'), findsOneWidget);
    expect(find.text('2019 Mazda MX-5 Miata RF · Grand Touring'), findsOneWidget);

    final ctx = t.element(find.byType(GarageScreen));
    final user = BlocProvider.of<UserCubit>(ctx).state.user!;
    expect(user.name, 'Driver');
    expect(user.unitSystem, UnitSystem.imperial);

    final v = BlocProvider.of<GarageCubit>(ctx).state.selected!;
    expect(v.vin, vin);
    expect(v.odometerMiles, 48214);
    expect(v.odometerHistory, hasLength(1));
    expect(v.specs.engine, '2.0L I4');
    expect(BlocProvider.of<ScheduleCubit>(ctx).state.entries, isNotEmpty); // default schedule built
  });

  testWidgets('km entry is stored as miles; first user takes the chosen unit', (t) async {
    await open(t);
    await startFlow(t);
    await enterVin(t, vin);
    await t.tap(find.text('Decode VIN'));
    await t.pumpAndSettle();

    await t.tap(find.text('km'));
    await t.pump();
    await t.enterText(find.widgetWithText(TextField, ''), '100000');
    await t.tap(find.text('Add vehicle'));
    await t.pumpAndSettle();

    final ctx = t.element(find.byType(GarageScreen));
    expect(BlocProvider.of<UserCubit>(ctx).state.unitSystem, UnitSystem.metric);
    expect(BlocProvider.of<GarageCubit>(ctx).state.selected!.odometerMiles, 62137);
    expect(find.text('100,000'), findsOneWidget);
  });

  testWidgets('an existing user keeps their unit preference', (t) async {
    await open(t, with_: InMemoryRepositories(data));
    await t.tap(find.text('+')); // garage chip row
    await t.pumpAndSettle();
    await enterVin(t, vin);
    await t.tap(find.text('Decode VIN'));
    await t.pumpAndSettle();
    await t.tap(find.text('km'));
    await t.pump();
    await t.enterText(find.widgetWithText(TextField, ''), '1000');
    await t.tap(find.text('Add vehicle'));
    await t.pumpAndSettle();

    final ctx = t.element(find.byType(GarageScreen));
    expect(BlocProvider.of<UserCubit>(ctx).state.unitSystem, UnitSystem.imperial);
    expect(BlocProvider.of<GarageCubit>(ctx).state.vehicles, hasLength(3));
  });

  testWidgets('a VIN already in the garage is rejected before any lookup', (t) async {
    await open(t, with_: InMemoryRepositories(data));
    await t.tap(find.text('+'));
    await t.pumpAndSettle();
    await enterVin(t, data.mx5.vin);
    await t.tap(find.text('Decode VIN'));
    await t.pumpAndSettle();
    expect(find.text('That VIN is already in your garage.'), findsOneWidget);
    expect(decoder.requested, isEmpty);
  });

  testWidgets('a VIN whose check digit is wrong warns first, and a second tap looks it up anyway', (t) async {
    await open(t, with_: InMemoryRepositories(data));
    await t.tap(find.text('+'));
    await t.pumpAndSettle();
    await enterVin(t, '1M8GDM9A1KP042788'); // the real check digit is X

    await t.tap(find.text('Decode VIN'));
    await t.pumpAndSettle();
    expect(find.textContaining('check digit'), findsOneWidget);
    expect(decoder.requested, isEmpty);

    await t.tap(find.text('Decode VIN'));
    await t.pumpAndSettle();
    expect(decoder.requested, ['1M8GDM9A1KP042788']);
  });

  testWidgets('a VIN with a correct check digit, or a non-North-American one, is not questioned', (t) async {
    await open(t, with_: InMemoryRepositories(data));
    await t.tap(find.text('+'));
    await t.pumpAndSettle();
    await enterVin(t, '1M8GDM9AXKP042788');
    await t.tap(find.text('Decode VIN'));
    await t.pumpAndSettle();
    expect(find.textContaining('check digit'), findsNothing);
    expect(decoder.requested, ['1M8GDM9AXKP042788']);
  });

  testWidgets('unreachable lookup offers manual entry, which validates', (t) async {
    await open(t, result: const VinDecodeError(VinDecodeFailure.unreachable));
    await startFlow(t);
    await enterVin(t, vin);
    await t.tap(find.text('Decode VIN'));
    await t.pumpAndSettle();
    expect(find.textContaining('Could not reach the VIN lookup'), findsOneWidget);

    await t.tap(find.text('Enter details manually'));
    await t.pumpAndSettle();
    expect(find.text('Step 2 of 2'), findsOneWidget);
    expect(find.text('Decoded'.toUpperCase()), findsNothing);

    await t.enterText(find.widgetWithText(TextField, 'Year'), '1950');
    await t.enterText(find.widgetWithText(TextField, '').last, '1000');
    await t.tap(find.text('Add vehicle'));
    await t.pump();
    expect(find.textContaining('Enter a model year between 1981'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Year'), '2015');
    await t.tap(find.text('Add vehicle'));
    await t.pump();
    expect(find.text('Enter the make and model.'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Make'), 'Subaru');
    await t.enterText(find.widgetWithText(TextField, 'Model'), 'WRX');
    await t.tap(find.text('EV'));
    await t.pump();
    await t.tap(find.text('Add vehicle'));
    await t.pumpAndSettle();

    final v = BlocProvider.of<GarageCubit>(t.element(find.byType(GarageScreen))).state.selected!;
    expect((v.year, v.make, v.model, v.powertrain), (2015, 'Subaru', 'WRX', Powertrain.ev));
    expect(find.text('2015 Subaru WRX'), findsOneWidget);
  });

  testWidgets('an unrecognised VIN says so and still offers manual entry', (t) async {
    await open(t, result: const VinDecodeError(VinDecodeFailure.notRecognised));
    await startFlow(t);
    await enterVin(t, vin);
    await t.tap(find.text('Decode VIN'));
    await t.pumpAndSettle();
    expect(find.textContaining('was not recognised'), findsOneWidget);
    expect(find.text('Enter details manually'), findsOneWidget);

    // Editing the VIN clears the error and the manual shortcut.
    await enterVin(t, '${vin}X');
    expect(find.textContaining('was not recognised'), findsNothing);
    expect(find.text('Enter details manually'), findsNothing);
  });

  testWidgets('system back from step 2 returns to step 1; close leaves the flow', (t) async {
    await open(t);
    await startFlow(t);
    await enterVin(t, vin);
    await t.tap(find.text('Decode VIN'));
    await t.pumpAndSettle();
    expect(find.text('Step 2 of 2'), findsOneWidget);

    await t.tap(find.byTooltip('Back'));
    await t.pumpAndSettle();
    expect(find.text('Step 1 of 2'), findsOneWidget);
    expect(find.text(vin), findsOneWidget); // VIN kept

    await t.tap(find.byTooltip('Close'));
    await t.pumpAndSettle();
    expect(find.text('Your garage is empty'), findsOneWidget);
  });

  testWidgets('Profile "+ Add" opens the same flow', (t) async {
    await open(t, with_: InMemoryRepositories(data));
    await t.tap(find.text('Profile').last);
    await t.pumpAndSettle();
    await t.tap(find.text('+ Add'));
    await t.pumpAndSettle();
    expect(find.text('Enter your VIN'), findsOneWidget);
  });
}
