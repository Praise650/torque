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

abstract interface class OrderRepository {
  /// Every order, newest first.
  Stream<List<PartOrder>> watchAll();
  Future<void> upsert(PartOrder order);
  Future<void> delete(String orderId);

  /// Atomically marks the order received on [at] and adds its quantity to the
  /// shelf part it restocks (if that part still exists). Does nothing for an
  /// order that is already received or cancelled, so a double tap cannot
  /// count it twice.
  Future<void> receive(String orderId, DateTime at);
}

abstract interface class RecallRepository {
  /// Open and resolved recalls for the vehicle.
  Stream<List<Recall>> watch(String vehicleId);

  /// Replaces the stored recalls outright.
  Future<void> replaceForVehicle(String vehicleId, List<Recall> recalls);

  /// Stores a successful lookup made at [at]: adds and updates campaigns,
  /// keeps the ones already marked done, and removes none (the source answers
  /// "nothing found" in cases that don't mean a recall went away). Returns the
  /// campaigns not stored before.
  Future<List<Recall>> saveLookup(String vehicleId, List<Recall> found, {required DateTime at});

  /// Time of the last successful lookup, by vehicle id.
  Stream<Map<String, DateTime>> watchCheckedAt();

  Future<void> setStatus(String vehicleId, String campaignId, RecallStatus status);
}

abstract interface class GuideRepository {
  Stream<List<Guide>> watchAll();
  Future<Guide?> get(String id);
  Future<void> upsert(Guide guide);

  /// Ids of the guides the user bookmarked.
  Stream<Set<String>> watchSavedIds();
  Future<void> setSaved(String guideId, bool saved);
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
