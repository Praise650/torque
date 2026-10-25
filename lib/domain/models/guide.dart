import 'enums.dart';

class TorqueSpec {
  const TorqueSpec(this.label, this.newtonMetres);

  final String label;
  final double newtonMetres;

  double get footPounds => newtonMetres * 0.737562;
}

class GuideStep {
  const GuideStep(this.title, {this.body});

  final String title;
  final String? body;
}

class Guide {
  const Guide({
    required this.id,
    required this.title,
    this.kicker,
    this.fitment = const [],
    this.difficulty = GuideDifficulty.easy,
    required this.duration,
    this.steps = const [],
    this.torqueSpecs = const [],
    this.tools = const [],
    this.partIds = const [],
  });

  final String id;
  final String title;

  /// Chassis / engine line, e.g. "ND2 · 2.0 SKYACTIV-G".
  final String? kicker;

  /// Vehicle ids, or empty for any vehicle.
  final List<String> fitment;
  final GuideDifficulty difficulty;
  final Duration duration;
  final List<GuideStep> steps;
  final List<TorqueSpec> torqueSpecs;
  final List<String> tools;
  final List<String> partIds;

  bool fits(String vehicleId) => fitment.isEmpty || fitment.contains(vehicleId);
}
