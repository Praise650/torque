import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';

import '../domain/domain.dart';
import '../domain/repositories.dart';
import 'schedule_cubit.dart';
import 'user_cubit.dart';

class PartsState extends Equatable {
  const PartsState({
    this.loaded = false,
    this.shelf = const [],
    this.needsRestock = const [],
    this.reserved = const {},
    this.entries = const [],
    this.vehicles = const [],
  });

  final bool loaded;
  final List<Part> shelf;

  /// Short for an item that is due soon or overdue.
  final List<Part> needsRestock;

  /// partId → units reserved by upcoming services (all vehicles).
  final Map<String, int> reserved;

  /// Derived schedule entries that need parts, across all vehicles, most
  /// urgent first.
  final List<ScheduleEntry> entries;
  final List<Vehicle> vehicles;

  int reservedFor(String partId) => reserved[partId] ?? 0;

  @override
  List<Object?> get props => [loaded, shelf, needsRestock, reserved, entries, vehicles];
}

class PartsCubit extends Cubit<PartsState> {
  PartsCubit({
    required PartsRepository parts,
    required ServiceRepository services,
    required VehicleRepository vehicles,
    required UserCubit user,
    DateTime Function() now = DateTime.now,
  })  : _parts = parts,
        super(const PartsState()) {
    _sub = Rx.combineLatest4<List<Part>, List<ServiceItem>, List<Vehicle>, ReminderSettings, PartsState>(
      parts.watchAll(),
      services.watchAllItems(),
      vehicles.watchAll(),
      user.stream.startWith(user.state).map((s) => s.reminders).distinct(),
      (shelf, items, vehicleList, reminders) {
        final entries = deriveEntries(
          items: items,
          vehiclesById: {for (final v in vehicleList) v.id: v},
          shelf: shelf,
          reminders: reminders,
          today: now(),
        );
        final reserved = <String, int>{};
        for (final e in entries) {
          for (final r in e.item.parts) {
            reserved.update(r.partId, (q) => q + r.quantity, ifAbsent: () => r.quantity);
          }
        }
        return PartsState(
          loaded: true,
          shelf: shelf,
          reserved: reserved,
          entries: [for (final e in entries) if (e.item.parts.isNotEmpty) e],
          vehicles: vehicleList,
          needsRestock: partsNeedingRestock(
            itemStatuses: {for (final e in entries) e.item: e.status.status},
            shelf: shelf,
          ),
        );
      },
    ).listen(emit);
  }

  final PartsRepository _parts;
  late final StreamSubscription<PartsState> _sub;

  Future<void> save(Part part) => _parts.upsert(part);
  Future<void> remove(String partId) => _parts.delete(partId);

  /// Adjusts shelf quantity by [delta], clamped at 0.
  Future<void> adjust(String partId, int delta) async {
    for (final p in state.shelf) {
      if (p.id == partId) {
        final q = p.quantity + delta;
        await _parts.upsert(p.copyWith(quantity: q < 0 ? 0 : q));
        return;
      }
    }
  }

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }
}
