import 'package:flutter/material.dart';

import 'shell/app_gate.dart';
import 'shell/app_shell.dart';
import 'shell/reminder_routing.dart';
import 'ui/garage/garage_screen.dart';
import 'ui/log_service/log_service_fab.dart';
import 'ui/map/map_screen.dart';
import 'ui/parts/parts_screen.dart';
import 'ui/profile/profile_screen.dart';
import 'ui/schedule/schedule_screen.dart';
import 'theme/torque_theme.dart';

class TorqueApp extends StatelessWidget {
  const TorqueApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Torque',
    debugShowCheckedModeBanner: false,
    theme: buildTorqueTheme(),
    home: AppGate(
      shell: ReminderRouting(
        builder: (context, navigation) => AppShell(
          navigation: navigation,
          fabs: const {ShellTab.garage: LogServiceFab()},
          pages: const {
            ShellTab.garage: GarageScreen(),
            ShellTab.schedule: ScheduleScreen(),
            ShellTab.map: MapScreen(),
            ShellTab.parts: PartsScreen(),
            ShellTab.profile: ProfileScreen(),
          },
        ),
      ),
    ),
  );
}
