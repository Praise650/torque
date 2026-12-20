import '../../domain/repositories.dart';
import '../db/app_database.dart';
import 'drift_guide_repository.dart';
import 'drift_order_repository.dart';
import 'drift_parts_repository.dart';
import 'drift_recall_repository.dart';
import 'drift_reminder_log_repository.dart';
import 'drift_service_repository.dart';
import 'drift_user_repository.dart';
import 'drift_vehicle_repository.dart';

/// All repositories over one database; provided to the app at the root.
class Repositories {
  Repositories(AppDatabase db)
    : users = DriftUserRepository(db),
      vehicles = DriftVehicleRepository(db),
      services = DriftServiceRepository(db),
      parts = DriftPartsRepository(db),
      orders = DriftOrderRepository(db),
      recalls = DriftRecallRepository(db),
      guides = DriftGuideRepository(db),
      reminderLog = DriftReminderLogRepository(db);

  final UserRepository users;
  final VehicleRepository vehicles;
  final ServiceRepository services;
  final PartsRepository parts;
  final OrderRepository orders;
  final RecallRepository recalls;
  final GuideRepository guides;
  final ReminderLogRepository reminderLog;
}
