import 'package:rxdart/rxdart.dart';
import 'package:torque/data/repositories/repositories.dart';
import 'package:torque/domain/domain.dart';
import 'package:torque/domain/repositories.dart';
import 'package:torque/domain/sample_data.dart';

/// In-memory repositories for widget tests: no database, no real async, so
/// they work under the widget tester's fake clock. Updates propagate.
class InMemoryRepositories implements Repositories {
  InMemoryRepositories(SampleData data)
      : users = _Users(data.user),
        vehicles = _Vehicles(data.vehicles),
        services = _Services([...data.mx5Schedule, ...data.ioniq5Schedule]),
        parts = _Parts(data.parts),
        recalls = _Recalls(data.recalls),
        guides = _Guides(data.guides),
        reminderLog = _ReminderLog() {
    orders = _Orders(parts as _Parts);
  }

  InMemoryRepositories.empty()
      : users = _Users(null),
        vehicles = _Vehicles([]),
        services = _Services([]),
        parts = _Parts([]),
        recalls = _Recalls([]),
        guides = _Guides([]),
        reminderLog = _ReminderLog() {
    orders = _Orders(parts as _Parts);
  }

  @override
  final UserRepository users;
  @override
  final VehicleRepository vehicles;
  @override
  final ServiceRepository services;
  @override
  final PartsRepository parts;
  @override
  late final OrderRepository orders;
  @override
  final RecallRepository recalls;
  @override
  final GuideRepository guides;
  @override
  final ReminderLogRepository reminderLog;
}

class _Users implements UserRepository {
  _Users(User? u) : _s = BehaviorSubject.seeded(u);
  final BehaviorSubject<User?> _s;
  @override
  Stream<User?> watch() => _s;
  @override
  Future<void> save(User user) async => _s.add(user);
}

class _Vehicles implements VehicleRepository {
  _Vehicles(List<Vehicle> v) : _s = BehaviorSubject.seeded(v);
  final BehaviorSubject<List<Vehicle>> _s;
  @override
  Stream<List<Vehicle>> watchAll() => _s;
  @override
  Future<void> upsert(Vehicle v) async {
    final list = [..._s.value];
    final i = list.indexWhere((x) => x.id == v.id);
    i < 0 ? list.add(v) : list[i] = v;
    _s.add(list);
  }

  @override
  Future<void> delete(String id) async => _s.add(_s.value.where((v) => v.id != id).toList());
  @override
  Future<void> recordOdometer(String id, {required int miles, required OdometerSource source, required DateTime at}) async {
    _s.add([for (final v in _s.value) v.id == id ? v.copyWith(odometerMiles: miles, odometerSource: source, lastSync: at) : v]);
  }
}

class _Services implements ServiceRepository {
  _Services(List<ServiceItem> i) : _items = BehaviorSubject.seeded(i);
  final BehaviorSubject<List<ServiceItem>> _items;
  final _log = BehaviorSubject.seeded(<ServiceLogEntry>[]);
  @override
  Stream<List<ServiceItem>> watchAllItems() => _items;
  @override
  Stream<List<ServiceItem>> watchItems(String vehicleId) =>
      _items.map((l) => l.where((i) => i.vehicleId == vehicleId).toList());
  @override
  Future<void> upsertItem(ServiceItem item) async {
    final list = [..._items.value];
    final i = list.indexWhere((x) => x.id == item.id);
    i < 0 ? list.add(item) : list[i] = item;
    _items.add(list);
  }

  @override
  Future<void> deleteItem(String id) async => _items.add(_items.value.where((i) => i.id != id).toList());
  @override
  Stream<List<ServiceLogEntry>> watchLog(String vehicleId) =>
      _log.map((l) => l.where((e) => e.vehicleId == vehicleId).toList());
  @override
  Future<List<Part>> logService(ServiceLogEntry entry) async {
    _log.add([entry, ..._log.value]);
    // Like the Drift repository: logged items restart their interval.
    _items.add([
      for (final i in _items.value)
        entry.serviceItemIds.contains(i.id)
            ? i.copyWith(lastDoneMileage: entry.mileage, lastDoneDate: entry.date)
            : i,
    ]);
    return const [];
  }
}

class _Parts implements PartsRepository {
  _Parts(List<Part> p) : _s = BehaviorSubject.seeded(p);
  final BehaviorSubject<List<Part>> _s;
  List<Part> get value => _s.value;
  @override
  Stream<List<Part>> watchAll() => _s;
  @override
  Future<void> upsert(Part part) async {
    final list = [..._s.value];
    final i = list.indexWhere((x) => x.id == part.id);
    i < 0 ? list.add(part) : list[i] = part;
    _s.add(list);
  }

  @override
  Future<void> delete(String id) async => _s.add(_s.value.where((p) => p.id != id).toList());
}

class _Orders implements OrderRepository {
  _Orders(this._parts);
  final _Parts _parts;
  final _s = BehaviorSubject<List<PartOrder>>.seeded([]);

  @override
  Stream<List<PartOrder>> watchAll() => _s;

  @override
  Future<void> upsert(PartOrder order) async {
    final list = [..._s.value];
    final i = list.indexWhere((x) => x.id == order.id);
    i < 0 ? list.insert(0, order) : list[i] = order;
    _s.add(list);
  }

  @override
  Future<void> delete(String id) async => _s.add(_s.value.where((o) => o.id != id).toList());

  @override
  Future<void> receive(String orderId, DateTime at) async {
    final order = _s.value.where((o) => o.id == orderId).firstOrNull;
    if (order == null || !order.isOpen) return;
    await upsert(order.copyWith(status: OrderStatus.received, receivedOn: at));
    // Read the current value: awaiting a stream stalls under the widget tester's fake clock.
    final part = _parts.value.where((p) => p.id == order.partId).firstOrNull;
    if (part != null) await _parts.upsert(part.copyWith(quantity: part.quantity + order.quantity));
  }
}

class _Recalls implements RecallRepository {
  _Recalls(List<Recall> r) : _s = BehaviorSubject.seeded(r);
  final BehaviorSubject<List<Recall>> _s;
  @override
  Stream<List<Recall>> watch(String vehicleId) => _s.map((l) => l.where((r) => r.vehicleId == vehicleId).toList());
  @override
  Future<List<Recall>> saveLookup(String vehicleId, List<Recall> found, {required DateTime at}) async {
    final stored = {for (final r in _s.value.where((r) => r.vehicleId == vehicleId)) r.campaignId: r};
    final merged = {
      ...stored,
      for (final r in found) r.campaignId: stored[r.campaignId]?.isOpen == false ? stored[r.campaignId]! : r,
    };
    _s.add([..._s.value.where((r) => r.vehicleId != vehicleId), ...merged.values]);
    _checked.add({..._checked.value, vehicleId: at});
    return [for (final r in found) if (!stored.containsKey(r.campaignId)) r];
  }

  final _checked = BehaviorSubject<Map<String, DateTime>>.seeded({});

  @override
  Stream<Map<String, DateTime>> watchCheckedAt() => _checked;

  @override
  Future<void> setStatus(String vehicleId, String campaignId, RecallStatus status) async => _s.add([
        for (final r in _s.value)
          if (r.vehicleId == vehicleId && r.campaignId == campaignId)
            Recall(
              campaignId: r.campaignId,
              vehicleId: r.vehicleId,
              summary: r.summary,
              status: status,
              reportedOn: r.reportedOn,
              component: r.component,
              consequence: r.consequence,
              remedy: r.remedy,
              parkIt: r.parkIt,
              parkOutside: r.parkOutside,
            )
          else
            r,
      ]);

  @override
  Future<void> replaceForVehicle(String vehicleId, List<Recall> recalls) async =>
      _s.add([..._s.value.where((r) => r.vehicleId != vehicleId), ...recalls]);
}

class _Guides implements GuideRepository {
  _Guides(List<Guide> g) : _s = BehaviorSubject.seeded(g);
  final BehaviorSubject<List<Guide>> _s;
  @override
  Stream<List<Guide>> watchAll() => _s;
  @override
  Future<Guide?> get(String id) async => _s.value.where((g) => g.id == id).firstOrNull;
  @override
  Future<void> upsert(Guide g) async => _s.add([..._s.value.where((x) => x.id != g.id), g]);
  final _saved = BehaviorSubject<Set<String>>.seeded({});
  @override
  Stream<Set<String>> watchSavedIds() => _saved;
  @override
  Future<void> setSaved(String guideId, bool saved) async =>
      _saved.add(saved ? {..._saved.value, guideId} : ({..._saved.value}..remove(guideId)));
}

class _ReminderLog implements ReminderLogRepository {
  final _rows = <String, DateTime>{};

  @override
  Future<Set<String>> sentKeys(DateTime now) async =>
      {for (final e in _rows.entries) if (!e.value.isAfter(now)) e.key};

  @override
  Future<void> replacePending(Map<String, DateTime> pending, {required DateTime now}) async {
    _rows.removeWhere((_, at) => at.isAfter(now) || at.isBefore(now.subtract(const Duration(days: 730))));
    _rows.addAll(pending);
  }
}
