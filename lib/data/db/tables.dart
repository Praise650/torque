import 'package:drift/drift.dart';

import '../../domain/models/enums.dart';

@DataClassName('UserRow')
class Users extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get email => text().nullable()();
  TextColumn get city => text().nullable()();
  TextColumn get unitSystem => textEnum<UnitSystem>()();
  BoolColumn get pushEnabled => boolean().withDefault(const Constant(true))();
  IntColumn get leadDistanceMiles =>
      integer().withDefault(const Constant(1000))();
  IntColumn get leadTimeDays => integer().withDefault(const Constant(30))();
  IntColumn get quietHoursStartMinute => integer().nullable()();
  IntColumn get quietHoursEndMinute => integer().nullable()();
  IntColumn get recallCheckDays => integer().withDefault(const Constant(7))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('VehicleRow')
class Vehicles extends Table {
  TextColumn get id => text()();
  TextColumn get vin => text()();
  IntColumn get year => integer()();
  TextColumn get make => text()();
  TextColumn get model => text()();
  TextColumn get trim => text().nullable()();
  TextColumn get powertrain => textEnum<Powertrain>()();
  TextColumn get engine => text().nullable()();
  TextColumn get output => text().nullable()();
  TextColumn get transmission => text().nullable()();
  TextColumn get oilSpec => text().nullable()();
  TextColumn get coolant => text().nullable()();
  TextColumn get tires => text().nullable()();
  IntColumn get pressureFront => integer().nullable()();
  IntColumn get pressureRear => integer().nullable()();
  IntColumn get odometerMiles => integer()();
  TextColumn get odometerSource => textEnum<OdometerSource>()();
  DateTimeColumn get lastSync => dateTime().nullable()();
  TextColumn get plate => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('OdometerReadingRow')
class OdometerReadings extends Table {
  IntColumn get rowId => integer().autoIncrement()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get date => dateTime()();
  IntColumn get miles => integer()();
}

@DataClassName('ModRow')
class Mods extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  DateTimeColumn get installedOn => dateTime()();
  IntColumn get installedAtMileage => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ModTemplateRow')
class ModTemplates extends Table {
  TextColumn get modId =>
      text().references(Mods, #id, onDelete: KeyAction.cascade)();
  TextColumn get key => text()();
  TextColumn get name => text()();
  TextColumn get spec => text().nullable()();
  TextColumn get category => textEnum<ServiceCategory>()();
  IntColumn get distanceIntervalMiles => integer().nullable()();
  IntColumn get timeIntervalDays => integer().nullable()();

  @override
  Set<Column> get primaryKey => {modId, key};
}

@DataClassName('ServiceItemRow')
class ServiceItems extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get spec => text().nullable()();
  TextColumn get category => textEnum<ServiceCategory>()();
  IntColumn get distanceIntervalMiles => integer().nullable()();
  IntColumn get timeIntervalDays => integer().nullable()();
  IntColumn get lastDoneMileage => integer()();
  DateTimeColumn get lastDoneDate => dateTime()();
  TextColumn get guideId => text().nullable()();
  TextColumn get sourceModId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ServiceItemPartRow')
class ServiceItemParts extends Table {
  TextColumn get itemId =>
      text().references(ServiceItems, #id, onDelete: KeyAction.cascade)();
  TextColumn get partId => text()();
  IntColumn get quantity => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {itemId, partId};
}

@DataClassName('ServiceLogRow')
class ServiceLogEntries extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get date => dateTime()();
  IntColumn get mileage => integer()();
  IntColumn get costCents => integer().nullable()();
  TextColumn get shop => text().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Item ids are plain text, not a foreign key: history must survive an item
/// being deleted from the schedule.
@DataClassName('ServiceLogItemRow')
class ServiceLogItems extends Table {
  TextColumn get entryId =>
      text().references(ServiceLogEntries, #id, onDelete: KeyAction.cascade)();
  TextColumn get itemId => text()();

  @override
  Set<Column> get primaryKey => {entryId, itemId};
}

@DataClassName('ServiceLogReceiptRow')
class ServiceLogReceipts extends Table {
  TextColumn get entryId =>
      text().references(ServiceLogEntries, #id, onDelete: KeyAction.cascade)();
  TextColumn get path => text()();

  @override
  Set<Column> get primaryKey => {entryId, path};
}

@DataClassName('PartRow')
class Parts extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get partNumber => text().nullable()();
  IntColumn get quantity => integer()();
  TextColumn get unit => text().withDefault(const Constant('ea'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Part and vehicle links are plain text, not foreign keys: an order must
/// survive its part being removed from the shelf.
@DataClassName('PartOrderRow')
class PartOrders extends Table {
  TextColumn get id => text()();
  TextColumn get partId => text().nullable()();
  TextColumn get partName => text()();
  IntColumn get quantity => integer()();
  TextColumn get unit => text().withDefault(const Constant('ea'))();
  TextColumn get vendor => text().nullable()();
  IntColumn get priceCents => integer().nullable()();
  DateTimeColumn get orderedOn => dateTime()();
  DateTimeColumn get expectedOn => dateTime().nullable()();
  DateTimeColumn get receivedOn => dateTime().nullable()();

  /// `OrderStatus.name`.
  TextColumn get status => text()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PartVehicleRow')
class PartVehicles extends Table {
  TextColumn get partId =>
      text().references(Parts, #id, onDelete: KeyAction.cascade)();
  TextColumn get vehicleId => text()();

  @override
  Set<Column> get primaryKey => {partId, vehicleId};
}

@DataClassName('RecallRow')
class Recalls extends Table {
  TextColumn get campaignId => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get summary => text()();
  TextColumn get status => textEnum<RecallStatus>()();
  DateTimeColumn get reportedOn => dateTime().nullable()();
  TextColumn get component => text().nullable()();
  TextColumn get consequence => text().nullable()();
  TextColumn get remedy => text().nullable()();
  BoolColumn get parkIt => boolean().withDefault(const Constant(false))();
  BoolColumn get parkOutside => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {campaignId, vehicleId};
}

/// When each vehicle's recalls were last looked up successfully.
@DataClassName('RecallCheckRow')
class RecallChecks extends Table {
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get checkedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {vehicleId};
}

/// Steps, torque specs, tools, part ids and fitment are read as a unit and
/// never queried individually, so they live in one JSON document.
@DataClassName('GuideRow')
class Guides extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get kicker => text().nullable()();
  TextColumn get difficulty => textEnum<GuideDifficulty>()();
  IntColumn get durationMinutes => integer()();
  TextColumn get body => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Reminders already sent or scheduled, so none is sent twice. Rows whose
/// [fireAt] is in the future are pending and are rebuilt on every re-plan.
/// Bookmarked guides. The id is plain text, not a foreign key, so a bookmark
/// survives a guide being re-seeded or replaced.
@DataClassName('SavedGuideRow')
class SavedGuides extends Table {
  TextColumn get guideId => text()();
  DateTimeColumn get savedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {guideId};
}

@DataClassName('ReminderLogRow')
class ReminderLog extends Table {
  TextColumn get key => text()();
  DateTimeColumn get fireAt => dateTime()();

  @override
  Set<Column> get primaryKey => {key};
}
