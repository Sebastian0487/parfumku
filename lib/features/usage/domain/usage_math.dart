import 'dart:math';

import 'usage_entry.dart';

double spraysToMl(int sprays, double mlPerSpray) => sprays * mlPerSpray;

double computeRemainingMl({
  required double baselineMl,
  required DateTime baselineAt,
  required List<UsageEntry> logs,
}) {
  final used = logs
      .where((l) => !l.usedAt.isBefore(baselineAt))
      .fold<double>(0, (sum, l) => sum + l.ml);
  return max(0, baselineMl - used);
}

int spraysSince(DateTime baselineAt, List<UsageEntry> logs) => logs
    .where((l) => !l.usedAt.isBefore(baselineAt))
    .fold<int>(0, (sum, l) => sum + l.sprays);

double? recalibratedMlPerSpray({
  required double baselineMl,
  required double measuredMl,
  required int spraysSinceBaseline,
}) {
  if (spraysSinceBaseline <= 0) return null;
  final perSpray = (baselineMl - measuredMl) / spraysSinceBaseline;
  return perSpray > 0 ? perSpray : null;
}
