import 'domain.dart';

abstract interface class UserRepository {
  /// Emits null until a user exists.
  Stream<User?> watch();
  Future<void> save(User user);
}

abstract interface class VehicleRepository {
  Stream<List<Vehicle>> watchAll();
  Future<void> upsert(Vehicle vehicle);
  Future<void> delete(String vehicleId);

  /// Updates the odometer and appends a reading to the history.
  Future<void> recordOdometer(
    String vehicleId, {
    required int miles,
    required OdometerSource source,
    required DateTime at,
  });
}

abstract interface class ServiceRepository {
  Stream<List<ServiceItem>> watchItems(String vehicleId);
  Stream<List<ServiceItem>> watchAllItems();
  Future<void> upsertItem(ServiceItem item);
  Future<void> deleteItem(String itemId);

  /// Newest first.
  Stream<List<ServiceLogEntry>> watchLog(String vehicleId);

  /// Atomically stores [entry], resets the logged items and consumes their
  /// parts from the shelf. Returns parts that hit quantity 0.
  Future<List<Part>> logService(ServiceLogEntry entry);
}

abstract interface class PartsRepository {
  Stream<List<Part>> watchAll();
  Future<void> upsert(Part part);
  Future<void> delete(String partId);
}

abstract interface class RecallRepository {
  /// Open and resolved recalls for the vehicle.
  Stream<List<Recall>> watch(String vehicleId);

  /// Replaces the stored recalls with the latest lookup result.
  Future<void> replaceForVehicle(String vehicleId, List<Recall> recalls);
}

abstract interface class GuideRepository {
  Stream<List<Guide>> watchAll();
  Future<Guide?> get(String id);
  Future<void> upsert(Guide guide);
}

/// Remembers which reminders were sent so none repeats.
abstract interface class ReminderLogRepository {
  /// Keys of reminders whose delivery time has passed.
  Future<Set<String>> sentKeys(DateTime now);

  /// Replaces the pending reminders (those not yet due at [now]) with
  /// [pending], key to delivery time, and forgets sent ones older than
  /// two years.
  Future<void> replacePending(Map<String, DateTime> pending, {required DateTime now});
}
