import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/usage/domain/depletion.dart';
import 'package:parfum_application_1/features/usage/domain/usage_entry.dart';

void main() {
  final now = DateTime(2026, 11, 13, 12);
  UsageEntry log(double ml, int daysAgo) => UsageEntry(
    id: 0,
    sprays: 1,
    ml: ml,
    usedAt: now.subtract(Duration(days: daysAgo)),
  );

  test('no logs → cannot estimate', () {
    expect(estimateDepletion(remainingMl: 50, logs: [], now: now), isNull);
  });

  test('zero ml used → cannot estimate', () {
    expect(
      estimateDepletion(remainingMl: 50, logs: [log(0, 10)], now: now),
      isNull,
    );
  });

  test('30 days of 1 ml/day with 60 ml left → 60 days', () {
    final logs = [for (var d = 1; d <= 30; d++) log(1, d)];
    final e = estimateDepletion(remainingMl: 60, logs: logs, now: now)!;
    expect(e.daysLeft, 60);
    expect(e.rough, isFalse);
    expect(e.date, now.add(const Duration(days: 60)));
  });

  test('history under 7 days uses all history and is rough', () {
    final logs = [log(1, 3), log(1, 2), log(1, 1)];
    final e = estimateDepletion(remainingMl: 30, logs: logs, now: now)!;
    expect(e.daysLeft, 30);
    expect(e.rough, isTrue);
  });

  test('logs older than 30 days are ignored once history ≥ 7 days', () {
    final logs = [log(100, 100), for (var d = 1; d <= 30; d++) log(1, d)];
    expect(
      estimateDepletion(remainingMl: 60, logs: logs, now: now)!.daysLeft,
      60,
    );
  });

  test('only old usage (none in last 30 days) → cannot estimate', () {
    expect(
      estimateDepletion(remainingMl: 60, logs: [log(5, 90)], now: now),
      isNull,
    );
  });
}
