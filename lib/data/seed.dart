import '../domain/sample_data.dart';
import 'repositories/repositories.dart';

/// Loads [SampleData] into an empty database. No-op once a user exists, so
/// it is safe to call on every launch while screens are built on sample data.
Future<bool> seedIfEmpty(Repositories repos, {SampleData? data}) async {
  if (await repos.users.watch().first != null) return false;
  final d = data ?? SampleData();

  await repos.users.save(d.user);
  for (final v in d.vehicles) {
    await repos.vehicles.upsert(v);
  }
  for (final p in d.parts) {
    await repos.parts.upsert(p);
  }
  for (final g in d.guides) {
    await repos.guides.upsert(g);
  }
  for (final i in d.mx5Schedule) {
    await repos.services.upsertItem(i);
  }
  for (final i in d.ioniq5Schedule) {
    await repos.services.upsertItem(i);
  }
  for (final r in d.recalls) {
    await repos.recalls.replaceForVehicle(r.vehicleId, [r]);
  }
  return true;
}
