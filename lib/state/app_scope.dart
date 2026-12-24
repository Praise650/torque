import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/export/system_file_sharer.dart';
import '../data/repositories/repositories.dart';
import '../data/notifications/local_reminder_notifier.dart';
import '../data/recalls/nhtsa_recall_lookup.dart';
import '../data/transit/overpass_transit_finder.dart';
import '../data/vin/nhtsa_vin_decoder.dart';
import '../domain/file_sharer.dart';
import '../domain/recall_lookup.dart';
import '../domain/reminder_notifier.dart';
import '../domain/transit.dart';
import '../domain/vin_decoder.dart';
import '../ui/reminder_copy.dart';
import 'garage_cubit.dart';
import 'orders_cubit.dart';
import 'parts_cubit.dart';
import 'recall_cubit.dart';
import 'reminder_cubit.dart';
import 'schedule_cubit.dart';
import 'user_cubit.dart';

/// Provides the repositories and app-wide cubits to the widget tree.
class AppScope extends StatelessWidget {
  const AppScope({
    super.key,
    required this.repositories,
    this.vinDecoder,
    this.transitFinder,
    this.reminderNotifier,
    this.recallLookup,
    this.fileSharer,
    required this.child,
  });

  final Repositories repositories;

  /// Defaults to NHTSA vPIC.
  final VinDecoder? vinDecoder;

  /// Defaults to OpenStreetMap through Overpass.
  final TransitStopFinder? transitFinder;

  /// Defaults to the platform's local notifications.
  final ReminderNotifier? reminderNotifier;

  /// Defaults to NHTSA.
  final RecallLookup? recallLookup;

  /// Defaults to the system share sheet.
  final FileSharer? fileSharer;
  final Widget child;

  @override
  Widget build(BuildContext context) => MultiRepositoryProvider(
    providers: [
      RepositoryProvider.value(value: repositories),
      RepositoryProvider<FileSharer>(
        create: (_) => fileSharer ?? const SystemFileSharer(),
      ),
    ],
    child: RepositoryProvider<VinDecoder>(
      create: (_) => vinDecoder ?? NhtsaVinDecoder(),
      child: RepositoryProvider<TransitStopFinder>(
        create: (_) => transitFinder ?? OverpassTransitFinder(),
        child: RepositoryProvider<ReminderNotifier>(
          create: (_) => reminderNotifier ?? LocalReminderNotifier(),
          child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => UserCubit(repositories.users)),
            BlocProvider(
              create: (_) => GarageCubit(
                vehicles: repositories.vehicles,
                recalls: repositories.recalls,
                services: repositories.services,
              ),
            ),
            BlocProvider(
              create: (c) => ScheduleCubit(
                services: repositories.services,
                parts: repositories.parts,
                garage: c.read<GarageCubit>(),
                user: c.read<UserCubit>(),
              ),
            ),
            BlocProvider(
              create: (c) => PartsCubit(
                parts: repositories.parts,
                services: repositories.services,
                vehicles: repositories.vehicles,
                user: c.read<UserCubit>(),
              ),
            ),
            BlocProvider(create: (_) => OrdersCubit(orders: repositories.orders)),
            BlocProvider(
              lazy: false, // plans reminders from launch, whichever tab is open
              create: (c) => ReminderCubit(
                notifier: c.read<ReminderNotifier>(),
                log: repositories.reminderLog,
                services: repositories.services,
                vehicles: repositories.vehicles,
                parts: repositories.parts,
                user: c.read<UserCubit>(),
                copy: reminderCopy,
              ),
            ),
            BlocProvider(
              lazy: false, // checks from launch, whichever tab is open
              create: (c) => RecallCubit(
                lookup: recallLookup ?? NhtsaRecallLookup(),
                recalls: repositories.recalls,
                vehicles: repositories.vehicles,
                user: c.read<UserCubit>(),
                notifier: c.read<ReminderNotifier>(),
                copy: recallCopy,
              ),
            ),
          ],
          child: child,
        ),
        ),
      ),
    ),
  );
}
