import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../state/garage_cubit.dart';
import '../state/user_cubit.dart';
import '../ui/add_vehicle/add_vehicle_page.dart';
import '../ui/welcome/welcome_screen.dart';

/// Root of the app: Welcome on first run (no user and no vehicles), the
/// [shell] otherwise. Adding the first vehicle creates the user, which moves
/// the app on from Welcome.
class AppGate extends StatelessWidget {
  const AppGate({super.key, required this.shell});

  final Widget shell;

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserCubit>().state;
    final garage = context.watch<GarageCubit>().state;

    // Wait for the first database read so a returning user never sees Welcome.
    if (!user.loaded || !garage.loaded) return const Scaffold(body: SizedBox.shrink());

    if (user.user == null && garage.vehicles.isEmpty) {
      return WelcomeScreen(onAddVehicle: () => showAddVehicle(context));
    }
    return shell;
  }
}
