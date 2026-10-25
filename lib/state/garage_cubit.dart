import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/domain.dart';
import '../domain/repositories.dart';

class GarageState extends Equatable {
  const GarageState({
    this.loaded = false,
    this.vehicles = const [],
    this.selectedId,
    this.recalls = const [],
  });

  final bool loaded;
  final List<Vehicle> vehicles;
  final String? selectedId;

  /// Recalls for the selected vehicle.
  final List<Recall> recalls;

  Vehicle? get selected {
    for (final v in vehicles) {
      if (v.id == selectedId) return v;
    }
    return vehicles.isEmpty ? null : vehicles.first;
  }

  List<Recall> get openRecalls => recalls.where((r) => r.isOpen).toList();

  GarageState copyWith({
    bool? loaded,
    List<Vehicle>? vehicles,
    String? selectedId,
    List<Recall>? recalls,
  }) =>
      GarageState(
        loaded: loaded ?? this.loaded,
        vehicles: vehicles ?? this.vehicles,
        selectedId: selectedId ?? this.selectedId,
        recalls: recalls ?? this.recalls,
      );

  @override
  List<Object?> get props => [loaded, vehicles, selectedId, recalls];
}

class GarageCubit extends Cubit<GarageState> {
  GarageCubit({
    required VehicleRepository vehicles,
    required RecallRepository recalls,
    required ServiceRepository services,
    DateTime Function() now = DateTime.now,
  })  : _vehicles = vehicles,
        _recalls = recalls,
        _services = services,
        _now = now,
        super(const GarageState()) {
    _vehicleSub = _vehicles.watchAll().listen(_onVehicles);
  }

  final VehicleRepository _vehicles;
  final RecallRepository _recalls;
  final ServiceRepository _services;
  final DateTime Function() _now;

  late final StreamSubscription<List<Vehicle>> _vehicleSub;
  StreamSubscription<List<Recall>>? _recallSub;
  String? _recallVehicleId;

  /// Set by [addVehicle] until the vehicle stream delivers the new vehicle.
  String? _pendingSelectId;

  void _onVehicles(List<Vehicle> vehicles) {
    String? selectedId;
    if (_pendingSelectId != null && vehicles.any((v) => v.id == _pendingSelectId)) {
      selectedId = _pendingSelectId;
      _pendingSelectId = null;
    } else if (vehicles.any((v) => v.id == state.selectedId)) {
      selectedId = state.selectedId;
    } else {
      selectedId = vehicles.isEmpty ? null : vehicles.first.id;
    }
    emit(state.copyWith(loaded: true, vehicles: vehicles, selectedId: selectedId));
    _watchRecalls(selectedId);
  }

  void _watchRecalls(String? vehicleId) {
    if (vehicleId == _recallVehicleId) return;
    _recallVehicleId = vehicleId;
    _recallSub?.cancel();
    if (vehicleId == null) {
      emit(state.copyWith(recalls: const []));
      return;
    }
    _recallSub = _recalls.watch(vehicleId).listen((r) => emit(state.copyWith(recalls: r)));
  }

  void select(String vehicleId) {
    if (!state.vehicles.any((v) => v.id == vehicleId)) return;
    emit(state.copyWith(selectedId: vehicleId, recalls: const []));
    _watchRecalls(vehicleId);
  }

  /// Saves the vehicle with its default schedule (powertrain rules plus
  /// mod-added items) and selects it.
  Future<void> addVehicle(Vehicle vehicle) async {
    _pendingSelectId = vehicle.id;
    await _vehicles.upsert(vehicle);
    for (final item in buildSchedule(vehicle, today: _now())) {
      await _services.upsertItem(item);
    }
  }

  /// Saves edits to a vehicle's details (specs, plate). Pass a vehicle built
  /// from the current state: mods and odometer history are written as given.
  Future<void> saveVehicle(Vehicle vehicle) => _vehicles.upsert(vehicle);

  /// Adds [mod] to the vehicle and the maintenance items it brings to the
  /// schedule (starting from the mod's install mileage and date).
  Future<void> addMod(String vehicleId, Mod mod) async {
    final v = state.vehicles.where((v) => v.id == vehicleId).firstOrNull;
    if (v == null) return;
    await _vehicles.upsert(v.copyWith(mods: [...v.mods, mod]));
    for (final item in itemsFromMods(v.copyWith(mods: [mod]))) {
      await _services.upsertItem(item);
    }
  }

  /// Removes the mod and the schedule items it added.
  Future<void> removeMod(String vehicleId, String modId) async {
    final v = state.vehicles.where((v) => v.id == vehicleId).firstOrNull;
    final mod = v?.mods.where((m) => m.id == modId).firstOrNull;
    if (v == null || mod == null) return;
    await _vehicles.upsert(v.copyWith(mods: [for (final m in v.mods) if (m.id != modId) m]));
    for (final t in mod.scheduleAdditions) {
      await _services.deleteItem('$modId:${t.key}');
    }
  }

  Future<void> recordOdometer(String vehicleId, int miles, OdometerSource source) =>
      _vehicles.recordOdometer(vehicleId, miles: miles, source: source, at: _now());

  Future<void> removeVehicle(String vehicleId) => _vehicles.delete(vehicleId);

  @override
  Future<void> close() {
    _vehicleSub.cancel();
    _recallSub?.cancel();
    return super.close();
  }
}
