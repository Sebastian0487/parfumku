import '../../collection/domain/collection_models.dart';
import '../../usage/domain/usage_entry.dart';

class CostPerUse {
  const CostPerUse({
    required this.bottle,
    required this.price,
    required this.wearDays,
    required this.sprays,
  });

  final BottleSnapshot bottle;
  final int price;
  final int wearDays;
  final int sprays;

  double? get perWear => wearDays == 0 ? null : price / wearDays;
  double? get perSpray => sprays == 0 ? null : price / sprays;
}

/// Hanya botol berharga beli. Urut dari yang paling hemat per hari pakai;
/// yang belum pernah dipakai di bawah.
List<CostPerUse> costPerUse(
  List<BottleSnapshot> bottles,
  List<UsageEntryWithBottle> usage,
) {
  final days = <int, Set<DateTime>>{};
  final sprays = <int, int>{};
  for (final u in usage) {
    final d = u.entry.usedAt;
    days
        .putIfAbsent(u.bottleId, () => {})
        .add(DateTime(d.year, d.month, d.day));
    sprays[u.bottleId] = (sprays[u.bottleId] ?? 0) + u.entry.sprays;
  }
  final rows = [
    for (final b in bottles)
      if (b.isFull && b.purchasePrice != null && b.purchasePrice! > 0)
        CostPerUse(
          bottle: b,
          price: b.purchasePrice!,
          wearDays: days[b.bottleId]?.length ?? 0,
          sprays: sprays[b.bottleId] ?? 0,
        ),
  ];
  rows.sort((a, b) {
    final x = a.perWear;
    final y = b.perWear;
    if (x == null && y == null) return b.price.compareTo(a.price);
    if (x == null) return 1;
    if (y == null) return -1;
    return x.compareTo(y);
  });
  return rows;
}
