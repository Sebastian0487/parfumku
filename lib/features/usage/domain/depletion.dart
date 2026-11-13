import 'dart:math';

import 'usage_entry.dart';

const kDepletionWindowDays = 30;
const kMinHistoryDays = 7;

class DepletionEstimate {
  const DepletionEstimate({
    required this.daysLeft,
    required this.date,
    required this.rough,
  });

  final int daysLeft;
  final DateTime date;
  final bool rough;
}

DepletionEstimate? estimateDepletion({
  required double remainingMl,
  required List<UsageEntry> logs,
  required DateTime now,
}) {
  if (logs.isEmpty) return null;
  final earliest = logs
      .map((l) => l.usedAt)
      .reduce((a, b) => a.isBefore(b) ? a : b);
  final spanDays = max(1, now.difference(earliest).inDays);

  final double rate;
  final bool rough;
  if (spanDays < kMinHistoryDays) {
    rate = logs.fold<double>(0, (s, l) => s + l.ml) / spanDays;
    rough = true;
  } else {
    final windowStart = now.subtract(
      const Duration(days: kDepletionWindowDays),
    );
    final recent = logs
        .where((l) => !l.usedAt.isBefore(windowStart))
        .fold<double>(0, (s, l) => s + l.ml);
    rate = recent / min(kDepletionWindowDays, spanDays);
    rough = false;
  }
  if (rate <= 0) return null;

  final daysLeft = (remainingMl / rate).ceil();
  return DepletionEstimate(
    daysLeft: daysLeft,
    date: now.add(Duration(days: daysLeft)),
    rough: rough,
  );
}
