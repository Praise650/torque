import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/torque_theme.dart';
import '../theme/tokens.dart';
import '../widgets/torque_icon.dart';

enum ShellTab { garage, schedule, map, parts, profile }

/// Lets pages switch tabs: `ShellNavigator.of(context).goTo(ShellTab.schedule)`.
class ShellNavigator extends InheritedWidget {
  const ShellNavigator({super.key, required this.goTo, required super.child});

  final void Function(ShellTab tab) goTo;

  static ShellNavigator of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ShellNavigator>()!;

  @override
  bool updateShouldNotify(ShellNavigator old) => false;
}

class _Dest {
  const _Dest(this.label, this.icon);
  final String label;
  final TorqueIconData icon;
}

const _destinations = [
  _Dest('Garage', TorqueIcons.car),
  _Dest('Schedule', TorqueIcons.calendarClock),
  _Dest('Map', TorqueIcons.mapPin),
  _Dest('Parts & DIY', TorqueIcons.wrench),
  _Dest('Profile', TorqueIcons.user),
];

/// Five-tab shell. Cupertino-style bar on iOS, Material 3 bar on Android.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    this.pages = const {},
    this.fabs = const {},
    this.navigation,
  });

  /// Real pages by tab; tabs not listed show a placeholder.
  final Map<ShellTab, Widget> pages;

  /// Floating action buttons by tab. Android only: iOS has none.
  final Map<ShellTab, Widget> fabs;

  /// Requests to switch tab from outside the shell (e.g. a tapped notification).
  final Stream<ShellTab>? navigation;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  StreamSubscription<ShellTab>? _navSub;

  @override
  void initState() {
    super.initState();
    _navSub = widget.navigation?.listen(
      (tab) => setState(() => _index = tab.index),
    );
  }

  @override
  void dispose() {
    _navSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      for (final (i, d) in _destinations.indexed)
        widget.pages[ShellTab.values[i]] ?? _Placeholder(d.label),
    ];
    final isIOS = Theme.of(context).platform == TargetPlatform.iOS;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ShellNavigator(
          goTo: (tab) => setState(() => _index = tab.index),
          child: IndexedStack(index: _index, children: pages),
        ),
      ),
      // Nudged from the Material default (16) to the design's 20 from the right
      // and 24 above the bar.
      floatingActionButton:
          isIOS || widget.fabs[ShellTab.values[_index]] == null
          ? null
          : Padding(
              padding: const EdgeInsets.only(right: 4, bottom: 8),
              child: widget.fabs[ShellTab.values[_index]],
            ),
      bottomNavigationBar: isIOS ? _iosBar() : _androidBar(),
    );
  }

  Widget _iosBar() {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: TorqueColors.bg,
        border: Border(top: BorderSide(color: TorqueColors.divider)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 56,
          child: Row(
            children: [
              for (final (i, d) in _destinations.indexed)
                Expanded(
                  child: _IosTab(
                    dest: d,
                    active: i == _index,
                    onTap: () => setState(() => _index = i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _androidBar() {
    return NavigationBarTheme(
      data: NavigationBarThemeData(
        height: 80,
        backgroundColor: TorqueColors.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: TorqueColors.accent200,
        indicatorShape: const StadiumBorder(),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => TorqueText.body(
            11,
            weight: s.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w600,
            color: s.contains(WidgetState.selected)
                ? TorqueColors.accent700
                : TorqueColors.neutral700,
            height: 1.2,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            size: 22,
            color: s.contains(WidgetState.selected)
                ? TorqueColors.accent700
                : TorqueColors.neutral700,
          ),
        ),
      ),
      child: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          for (final d in _destinations)
            NavigationDestination(icon: TorqueIcon(d.icon), label: d.label),
        ],
      ),
    );
  }
}

class _IosTab extends StatelessWidget {
  const _IosTab({
    required this.dest,
    required this.active,
    required this.onTap,
  });

  final _Dest dest;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? TorqueColors.accent700 : TorqueColors.neutral700;
    return Semantics(
      button: true,
      selected: active,
      label: dest.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TorqueIcon(dest.icon, size: 24, color: color),
            const SizedBox(height: 2),
            Text(
              dest.label,
              style: TorqueText.body(
                10,
                weight: active ? FontWeight.w700 : FontWeight.w600,
                color: color,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder(this.title);
  final String title;

  @override
  Widget build(BuildContext context) =>
      Center(child: Text(title, style: TorqueText.heading(30)));
}
