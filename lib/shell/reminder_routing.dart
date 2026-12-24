import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/reminder_notifier.dart';
import '../state/garage_cubit.dart';
import '../state/reminder_cubit.dart';
import '../ui/recalls/recalls_page.dart';
import 'app_shell.dart';

/// Sends a tapped reminder to the Schedule (a recall notice to its recalls): selects the vehicle it was about,
/// closes anything open on top, and asks the shell for the Schedule tab.
class ReminderRouting extends StatefulWidget {
  const ReminderRouting({super.key, required this.builder});

  final Widget Function(BuildContext context, Stream<ShellTab> navigation) builder;

  @override
  State<ReminderRouting> createState() => _ReminderRoutingState();
}

class _ReminderRoutingState extends State<ReminderRouting> {
  final _navigation = StreamController<ShellTab>.broadcast();
  StreamSubscription<ReminderTap>? _sub;

  @override
  void initState() {
    super.initState();
    final reminders = context.read<ReminderCubit>();
    _sub = reminders.taps.listen(_open);
    // After the first frame, so the shell is already listening.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final tap = await reminders.launchTap;
      if (tap != null && mounted) _open(tap);
    });
  }

  void _open(ReminderTap tap) {
    context.read<GarageCubit>().select(tap.vehicleId);
    Navigator.of(context).popUntil((r) => r.isFirst);
    if (tap.itemId == recallPayloadItem) {
      _navigation.add(ShellTab.garage);
      showRecalls(context, tap.vehicleId);
    } else {
      _navigation.add(ShellTab.schedule);
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    _navigation.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _navigation.stream);
}
