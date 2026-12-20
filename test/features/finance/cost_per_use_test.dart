import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/finance/domain/cost_per_use.dart';
import 'package:parfum_application_1/features/usage/domain/usage_entry.dart';

import '../../helpers/snapshots.dart';

UsageEntryWithBottle use(int bottleId, DateTime at, {int sprays = 3}) =>
    UsageEntryWithBottle(
      entry: UsageEntry(id: 1, sprays: sprays, ml: sprays * 0.1, usedAt: at),
      bottleId: bottleId,
      perfumeId: bottleId,
    );

void main() {
  test('cost per wear divides by distinct days, not by log rows', () {
    final b = snap(bottleId: 1, purchasePrice: 300000);
    final rows = costPerUse(
      [b],
      [
        use(1, DateTime(2026, 11, 1, 8)),
        use(1, DateTime(2026, 11, 1, 20)),
        use(1, DateTime(2026, 11, 2, 8)),
      ],
    );
    expect(rows.single.wearDays, 2);
    expect(rows.single.sprays, 9);
    expect(rows.single.perWear, 150000);
    expect(rows.single.perSpray, closeTo(300000 / 9, 1e-9));
  });

  test('sorted cheapest first, unused last, no price skipped', () {
    final cheap = snap(bottleId: 1, purchasePrice: 100000);
    final dear = snap(bottleId: 2, purchasePrice: 900000);
    final unused = snap(bottleId: 3, purchasePrice: 500000);
    final noPrice = snap(bottleId: 4);
    final day = DateTime(2026, 11, 1);
    final rows = costPerUse(
      [unused, dear, noPrice, cheap],
      [use(1, day), use(2, day)],
    );
    expect([for (final r in rows) r.bottle.bottleId], [1, 2, 3]);
    expect(rows.last.perWear, isNull);
  });
}
