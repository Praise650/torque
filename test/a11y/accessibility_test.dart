import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torque/domain/sample_data.dart';
import 'package:torque/shell/app_shell.dart';
import 'package:torque/state/app_scope.dart';
import 'package:torque/theme/torque_theme.dart';
import 'package:torque/ui/garage/garage_screen.dart';
import 'package:torque/ui/map/booking_sheet.dart';
import 'package:torque/ui/map/map_places.dart';
import 'package:torque/ui/map/map_screen.dart';
import 'package:torque/ui/parts/parts_screen.dart';
import 'package:torque/ui/profile/profile_screen.dart';
import 'package:torque/ui/schedule/schedule_screen.dart';
import 'package:torque/ui/welcome/welcome_screen.dart';

import '../fakes/fake_recall_lookup.dart';
import '../fakes/in_memory_repositories.dart';

/// Accessibility checks over every main screen on sample data: tap targets,
/// labels on tappable things, and no overflow at 2x text.
///
/// Text contrast is checked on the color pairs in test/theme/contrast_test.dart
/// instead of with Flutter's textContrastGuideline: that one samples rendered
/// pixels and reports antialiased edges of small regular-weight text as
/// failures (e.g. 1.6:1 for 5.5:1 text), though it did find the real
/// orange-fill problems that accentFill and accent2Fill now fix.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final data = SampleData();

  // Every tab is mounted so flows that cross tabs can be opened by tapping.
  // (Mounting a single page leaves the shell on the first tab, so the test
  // would silently check the wrong screen.)
  Map<ShellTab, Widget> tabs() => {
    ShellTab.garage: GarageScreen(now: () => data.today),
    ShellTab.schedule: const ScheduleScreen(),
    ShellTab.map: const MapScreen(liveMap: false),
    ShellTab.parts: const PartsScreen(),
    ShellTab.profile: const ProfileScreen(),
  };

  Future<void> tapText(WidgetTester t, String text, {bool last = false}) async {
    final target = last ? find.text(text).last : find.text(text).first;
    // At large text sizes the target can be below the fold of a lazy list.
    if (find.text(text).evaluate().isEmpty) {
      await t.scrollUntilVisible(find.text(text), 200, scrollable: find.byType(Scrollable).first);
    }
    await t.tap(target);
    await t.pumpAndSettle();
  }

  /// Screen name -> how to get there from the first tab.
  final screens = <String, Future<void> Function(WidgetTester)?>{
    'Garage': null,
    'Schedule': (t) => tapText(t, 'Schedule', last: true),
    'Map': (t) => tapText(t, 'Map', last: true),
    'Parts': (t) => tapText(t, 'Parts & DIY', last: true),
    'Profile': (t) => tapText(t, 'Profile', last: true),
    'Log service form': (t) async {
      await tapText(t, 'Schedule', last: true);
      await tapText(t, 'Log as done');
    },
    'Vehicle details': (t) async {
      await tapText(t, 'Profile', last: true);
      await tapText(t, '2020 Mazda MX-5 RF');
    },
    'Recalls': (t) async {
      await tapText(t, 'Profile', last: true);
      await tapText(t, '2020 Mazda MX-5 RF');
      await tapText(t, 'Recalls');
    },
    'Export sheet': (t) async {
      await tapText(t, 'Profile', last: true);
      final export = find.text('Export service history', skipOffstage: false);
      await t.scrollUntilVisible(export, 200, scrollable: find.byType(Scrollable).last);
      await t.ensureVisible(export);
      await t.pumpAndSettle();
      await t.tap(export);
      await t.pumpAndSettle();
      expect(find.text('CSV spreadsheet'), findsOneWidget);
    },
    'Orders tab': (t) async {
      await tapText(t, 'Parts & DIY', last: true);
      await tapText(t, 'Orders');
    },
    'Order editor': (t) async {
      await tapText(t, 'Parts & DIY', last: true);
      await tapText(t, 'Order');
    },
    'Guides tab': (t) async {
      await tapText(t, 'Parts & DIY', last: true);
      await tapText(t, 'Guides');
    },
    'Guide': (t) async {
      await tapText(t, 'Parts & DIY', last: true);
      await tapText(t, 'Engine oil & filter change');
    },
  };

  Future<void> pump(WidgetTester t, String name, {double textScale = 1}) async {
    t.view.physicalSize = const Size(390 * 3, 844 * 3);
    t.view.devicePixelRatio = 3; // contrast sampling is unreliable at 1x
    addTearDown(t.view.reset);
    await t.pumpWidget(AppScope(
      repositories: InMemoryRepositories(data),
      recallLookup: FakeRecallLookup(),
      child: MaterialApp(
        theme: buildTorqueTheme(),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: AppShell(pages: tabs()),
      ),
    ));
    for (var i = 0; i < 40; i++) {
      await t.pump();
    }
    await screens[name]?.call(t);
  }

  for (final name in screens.keys) {
    group(name, () {
      testWidgets('tap targets are big enough', (t) async {
        final handle = t.ensureSemantics();
        await pump(t, name);
        await expectLater(t, meetsGuideline(androidTapTargetGuideline));
        await expectLater(t, meetsGuideline(iOSTapTargetGuideline));
        handle.dispose();
      });

      testWidgets('tappable things have labels', (t) async {
        final handle = t.ensureSemantics();
        await pump(t, name);
        await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
        handle.dispose();
      });

      testWidgets('does not overflow at 2x text', (t) async {
        await pump(t, name, textScale: 2);
        expect(t.takeException(), isNull);
      });
    });
  }

  // Screens that are not part of the app shell.
  final standalone = <String, Widget Function()>{
    'Welcome': () => const WelcomeScreen(),
    'Booking sheet': () => Scaffold(
      body: BookingSheet(place: sampleMapPlaces.first, days: sampleBookingDays, onConfirm: (_) {}),
    ),
  };

  for (final entry in standalone.entries) {
    group(entry.key, () {
      Future<void> pumpIt(WidgetTester t, {double textScale = 1}) async {
        t.view.physicalSize = const Size(390 * 3, 844 * 3);
        t.view.devicePixelRatio = 3;
        addTearDown(t.view.reset);
        await t.pumpWidget(MaterialApp(
          theme: buildTorqueTheme(),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: entry.value(),
        ));
      }

      testWidgets('tap targets and labels', (t) async {
        final handle = t.ensureSemantics();
        await pumpIt(t);
        await expectLater(t, meetsGuideline(androidTapTargetGuideline));
        await expectLater(t, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
        handle.dispose();
      });

      testWidgets('does not overflow at 2x text', (t) async {
        await pumpIt(t, textScale: 2);
        expect(t.takeException(), isNull);
      });
    });
  }
}
