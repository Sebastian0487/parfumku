import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/insights/domain/idle_bottles.dart';

import '../../helpers/snapshots.dart';

void main() {
  final now = DateTime(2026, 11, 13);

  List<IdleBottle> idle(List<BottleSnapshot> b) =>
      findIdleBottles(b, now: now, idleMonths: 6);

  test('last used 12 months ago → idle for 12 months', () {
    final result = idle([snap(lastUsedAt: DateTime(2025, 11, 13))]);
    expect(result.single.monthsIdle, 12);
  });

  test('last used 5 months ago is not idle with 6-month threshold', () {
    expect(idle([snap(lastUsedAt: DateTime(2026, 6, 13))]), isEmpty);
  });

  test('never used, started 7 months ago → idle', () {
    final result = idle([snap(startedAt: DateTime(2026, 4, 10))]);
    expect(result.single.monthsIdle, 7);
  });

  test('ignored until tomorrow → hidden', () {
    expect(
      idle([
        snap(
          lastUsedAt: DateTime(2025, 1, 1),
          ignoredUntil: DateTime(2026, 11, 14),
        ),
      ]),
      isEmpty,
    );
  });

  test('sold bottle is never idle', () {
    expect(
      idle([snap(lastUsedAt: DateTime(2025, 1, 1), status: BottleStatus.sold)]),
      isEmpty,
    );
  });

  test('longest idle first', () {
    final result = idle([
      snap(name: 'A', lastUsedAt: DateTime(2026, 1, 1)),
      snap(name: 'B', lastUsedAt: DateTime(2025, 1, 1)),
    ]);
    expect(result.map((r) => r.bottle.perfumeName), ['B', 'A']);
  });
}
