import 'domain.dart';

abstract interface class RecallLookup {
  /// Recall campaigns issued for the vehicle's year, make and model. This is
  /// not a check of its VIN. Null when the lookup could not be done (no
  /// connection, timeout, server error). An empty list means nothing was found
  /// under that name, which may also be a spelling the source does not use.
  /// Never throws.
  Future<List<Recall>?> lookup(Vehicle vehicle);
}
