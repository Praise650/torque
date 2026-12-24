import 'dart:convert';

import '../../domain/domain.dart';
import '../db/app_database.dart';

Duration? daysToDuration(int? d) => d == null ? null : Duration(days: d);

User userFromRow(UserRow r) => User(
  id: r.id,
  name: r.name,
  email: r.email,
  city: r.city,
  unitSystem: r.unitSystem,
  reminders: ReminderSettings(
    pushEnabled: r.pushEnabled,
    leadDistanceMiles: r.leadDistanceMiles,
    leadTime: Duration(days: r.leadTimeDays),
    quietHoursStartMinute: r.quietHoursStartMinute,
    quietHoursEndMinute: r.quietHoursEndMinute,
    recallCheckInterval: Duration(days: r.recallCheckDays),
  ),
);

ServiceItem itemFromRow(ServiceItemRow r, List<ServiceItemPartRow> parts) =>
    ServiceItem(
      id: r.id,
      vehicleId: r.vehicleId,
      name: r.name,
      spec: r.spec,
      category: r.category,
      distanceIntervalMiles: r.distanceIntervalMiles,
      timeInterval: daysToDuration(r.timeIntervalDays),
      lastDoneMileage: r.lastDoneMileage,
      lastDoneDate: r.lastDoneDate,
      parts: [
        for (final p in parts) PartRequirement(p.partId, quantity: p.quantity),
      ],
      guideId: r.guideId,
      sourceModId: r.sourceModId,
    );

Recall recallFromRow(RecallRow r) => Recall(
  campaignId: r.campaignId,
  vehicleId: r.vehicleId,
  summary: r.summary,
  status: r.status,
  reportedOn: r.reportedOn,
  component: r.component,
  consequence: r.consequence,
  remedy: r.remedy,
  parkIt: r.parkIt,
  parkOutside: r.parkOutside,
);

String guideBodyToJson(Guide g) => jsonEncode({
  'fitment': g.fitment,
  'tools': g.tools,
  'partIds': g.partIds,
  'steps': [
    for (final s in g.steps) {'title': s.title, 'body': s.body},
  ],
  'torque': [
    for (final t in g.torqueSpecs) {'label': t.label, 'nm': t.newtonMetres},
  ],
});

Guide guideFromRow(GuideRow r) {
  final j = jsonDecode(r.body) as Map<String, dynamic>;
  List<String> strings(String k) => [
    for (final e in (j[k] as List? ?? const [])) e as String,
  ];
  return Guide(
    id: r.id,
    title: r.title,
    kicker: r.kicker,
    difficulty: r.difficulty,
    duration: Duration(minutes: r.durationMinutes),
    fitment: strings('fitment'),
    tools: strings('tools'),
    partIds: strings('partIds'),
    steps: [
      for (final s in (j['steps'] as List? ?? const []))
        GuideStep((s as Map)['title'] as String, body: s['body'] as String?),
    ],
    torqueSpecs: [
      for (final t in (j['torque'] as List? ?? const []))
        TorqueSpec((t as Map)['label'] as String, (t['nm'] as num).toDouble()),
    ],
  );
}
