import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';

import '../domain/domain.dart';
import '../domain/repositories.dart';
import 'garage_cubit.dart';
import 'user_cubit.dart';

/// A schedule item with everything the UI needs, derived at one instant.
class ScheduleEntry extends Equatable {
  const ScheduleEntry({
    required this.item,
    required this.status,
    required this.parts,
    this.estimate,
  });

  final ServiceItem item;
  final ItemStatus status;
  final PartsAvailability parts;
  final DueEstimate? estimate;

  @override
  List<Object?> get props => [item, status.status, status.remainingMiles, status.remainingDays, estimate?.date];
}

/// Derives entries for [items] against each item's own vehicle odometer.
List<ScheduleEntry> deriveEntries({
  required List<ServiceItem> items,
  required Map<String, Vehicle> vehiclesById,
  required List<Part> shelf,
  required ReminderSettings reminders,
  required DateTime today,
}) {
  final entries = <ScheduleEntry>[];
  for (final item in items) {
    final vehicle = vehiclesById[item.vehicleId];
    if (vehicle == null) continue;
    entries.add(ScheduleEntry(
      item: item,
      status: computeStatus(item, currentMiles: vehicle.odometerMiles, today: today, reminders: reminders),
      parts: partsAvailability(item, shelf),
      estimate: estimateDueDate(
        item,
        currentMiles: vehicle.odometerMiles,
        today: today,
        milesPerMonth: averageMilesPerMonth(vehicle.odometerHistory),
      ),
    ));
  }
  // Most urgent first: overdue, then soon, then ok; within a group by progress.
  entries.sort((a, b) {
    final byStatus = b.status.status.index.compareTo(a.status.status.index);
    return byStatus != 0 ? byStatus : b.status.progress.compareTo(a.status.progress);
  });
  return entries;
}

class ScheduleState extends Equatable {
  const ScheduleState({this.loaded = false, this.entries = const [], this.history = const []});

  final bool loaded;
  final List<ScheduleEntry> entries;
  final List<ServiceLogEntry> history;

  List<ScheduleEntry> get overdue => _by(ServiceStatus.overdue);
  List<ScheduleEntry> get dueSoon => _by(ServiceStatus.soon);
  List<ScheduleEntry> get later => _by(ServiceStatus.ok);

  /// "Next up" on the garage screen: the most urgent [count] items.
  List<ScheduleEntry> nextUp([int count = 3]) => entries.take(count).toList();

  List<ScheduleEntry> _by(ServiceStatus s) => entries.where((e) => e.status.status == s).toList();

  @override
  List<Object?> get props => [loaded, entries, history];
}

/// Schedule and history for the vehicle selected in [GarageCubit].
class ScheduleCubit extends Cubit<ScheduleState> {
  ScheduleCubit({
    required ServiceRepository services,
    required PartsRepository parts,
    required GarageCubit garage,
    required UserCubit user,
    DateTime Function() now = DateTime.now,
  })  : _services = services,
        _garage = garage,
        _now = now,
        super(const ScheduleState()) {
    final vehicle$ = garage.stream.startWith(garage.state).map((s) => s.selected).distinct();
    final user$ = user.stream.startWith(user.state).map((s) => s.reminders).distinct();

    _sub = Rx.combineLatest3<Vehicle?, ReminderSettings, List<Part>, ({Vehicle? v, ReminderSettings r, List<Part> p})>(
      vehicle$,
      user$,
      parts.watchAll(),
      (v, r, p) => (v: v, r: r, p: p),
    ).listen((c) {
      // Re-subscribe per input change. Done by hand rather than switchMap,
      // which waits on the old inner stream's cancel and stalls under fake
      // async (widget tests).
      _inner?.cancel();
      final v = c.v;
      if (v == null) {
        _inner = null;
        emit(const ScheduleState(loaded: true));
        return;
      }
      _inner = Rx.combineLatest2<List<ServiceItem>, List<ServiceLogEntry>, ScheduleState>(
        services.watchItems(v.id),
        services.watchLog(v.id),
        (items, log) => ScheduleState(
          loaded: true,
          history: log,
          entries: deriveEntries(
            items: items,
            vehiclesById: {v.id: v},
            shelf: c.p,
            reminders: c.r,
            today: _now(),
          ),
        ),
      ).listen(emit);
    });
  }

  final ServiceRepository _services;
  final GarageCubit _garage;
  final DateTime Function() _now;
  late final StreamSubscription<Object?> _sub;
  StreamSubscription<ScheduleState>? _inner;

  ServiceLogEntry? _draft(
    List<String> itemIds, {
    int? mileage,
    DateTime? date,
    int? costCents,
    String? shop,
    String? notes,
    List<String> receiptPaths = const [],
  }) {
    final vehicle = _garage.state.selected;
    if (vehicle == null) return null;
    final when = date ?? _now();
    return ServiceLogEntry(
      id: 'log-${when.microsecondsSinceEpoch}',
      vehicleId: vehicle.id,
      date: when,
      mileage: mileage ?? vehicle.odometerMiles,
      serviceItemIds: itemIds,
      costCents: costCents,
      shop: shop,
      notes: notes,
      receiptPaths: receiptPaths,
    );
  }

  /// Runs the log checks (see `verifyServiceLog`) without saving, so the form
  /// can show what it found before the user commits. Empty when all is well.
  List<Finding> verifyLog(
    List<String> itemIds, {
    int? mileage,
    DateTime? date,
    int? costCents,
  }) {
    final vehicle = _garage.state.selected;
    final entry = _draft(itemIds, mileage: mileage, date: date, costCents: costCents);
    if (vehicle == null || entry == null) return const [];
    return verifyServiceLog(
      entry: entry,
      vehicle: vehicle,
      log: state.history,
      itemNames: {for (final e in state.entries) e.item.id: e.item.name},
      now: _now(),
    );
  }

  /// Logs [itemIds] as done on the selected vehicle. Returns parts that ran
  /// out as a result (restock prompts). Raises the odometer if [mileage] is
  /// above the current reading.
  ///
  /// Throws [VerificationException] for an entry the checks block, or one they
  /// only warn about when [acknowledgedWarnings] is false. Forms call
  /// [verifyLog] first and ask the user, so this is the backstop for any
  /// other caller.
  Future<List<Part>> logService(
    List<String> itemIds, {
    int? mileage,
    DateTime? date,
    int? costCents,
    String? shop,
    String? notes,
    List<String> receiptPaths = const [],
    bool acknowledgedWarnings = false,
  }) async {
    final vehicle = _garage.state.selected;
    final entry = _draft(
      itemIds,
      mileage: mileage,
      date: date,
      costCents: costCents,
      shop: shop,
      notes: notes,
      receiptPaths: receiptPaths,
    );
    if (vehicle == null || entry == null) return const [];
    final findings = verifyLog(itemIds, mileage: mileage, date: date, costCents: costCents);
    if (findings.blocked || (findings.isNotEmpty && !acknowledgedWarnings)) {
      throw VerificationException(findings);
    }
    final depleted = await _services.logService(entry);
    if (entry.mileage > vehicle.odometerMiles) {
      await _garage.recordOdometer(vehicle.id, entry.mileage, OdometerSource.manual);
    }
    return depleted;
  }

  Future<void> addItem(ServiceItem item) => _services.upsertItem(item);
  Future<void> removeItem(String itemId) => _services.deleteItem(itemId);

  @override
  Future<void> close() {
    _sub.cancel();
    _inner?.cancel();
    return super.close();
  }
}
