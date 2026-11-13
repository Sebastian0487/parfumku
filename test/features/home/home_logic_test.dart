import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/home/domain/home_logic.dart';
import 'package:parfum_application_1/features/usage/domain/depletion.dart';
import 'package:parfum_application_1/features/usage/domain/usage_entry.dart';

import '../../helpers/snapshots.dart';

UsageEntryWithBottle _use(int bottleId, double ml) => UsageEntryWithBottle(
  entry: UsageEntry(id: 0, sprays: 1, ml: ml, usedAt: DateTime(2026, 11, 10)),
  bottleId: bottleId,
  perfumeId: bottleId,
);

void main() {
  final a = snap(bottleId: 201, name: 'Alpha');
  final b = snap(bottleId: 202, name: 'Bravo');
  final sold = snap(bottleId: 203, name: 'Sold', status: BottleStatus.sold);
  final empty = snap(bottleId: 204, name: 'Empty', status: BottleStatus.empty);

  test('quickSprayOrder: active only, most used first, then by name', () {
    final order = quickSprayOrder(
      [a, b, sold, empty],
      [_use(202, 3), _use(203, 10)],
    );
    expect(order.map((x) => x.perfumeName), ['Bravo', 'Alpha']);
  });

  test('topUsed returns only bottles with usage, most first', () {
    final top = topUsed([a, b], [_use(201, 1), _use(202, 2), _use(202, 2)]);
    expect(top.map((x) => x.perfumeName), ['Bravo', 'Alpha']);
    expect(topUsed([a, b], const []), isEmpty);
  });

  test('almostEmpty: ≤15% left or ≤30 days estimated', () {
    final low = snap(bottleId: 205, name: 'Low', remainingMl: 10);
    final soon = snap(bottleId: 206, name: 'Soon', remainingMl: 50);
    final fine = snap(bottleId: 207, name: 'Fine', remainingMl: 80);
    final result = almostEmpty(
      [low, soon, fine, sold],
      {
        206: DepletionEstimate(
          daysLeft: 20,
          date: DateTime(2026, 12, 1),
          rough: false,
        ),
        207: DepletionEstimate(
          daysLeft: 200,
          date: DateTime(2027, 6, 1),
          rough: false,
        ),
      },
    );
    expect(result.map((x) => x.perfumeName), ['Low', 'Soon']);
  });
}
