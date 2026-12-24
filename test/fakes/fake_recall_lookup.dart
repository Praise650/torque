import 'package:torque/domain/domain.dart';
import 'package:torque/domain/recall_lookup.dart';

/// Answers with [result] (null = lookup failed) and records who was asked.
class FakeRecallLookup implements RecallLookup {
  FakeRecallLookup([this.result = const []]);

  List<Recall>? result;
  final asked = <String>[];

  @override
  Future<List<Recall>?> lookup(Vehicle vehicle) async {
    asked.add(vehicle.id);
    return result;
  }
}
