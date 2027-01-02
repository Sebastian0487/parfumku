import '../../collection/domain/collection_models.dart';
import '../../usage/domain/depletion.dart';
import '../../usage/domain/usage_entry.dart';

const kAlmostEmptyFraction = 0.15;
const kAlmostEmptyDays = 30;

Map<int, double> _mlByBottle(List<UsageEntryWithBottle> usage) {
  final result = <int, double>{};
  for (final u in usage) {
    result[u.bottleId] = (result[u.bottleId] ?? 0) + u.entry.ml;
  }
  return result;
}

List<BottleSnapshot> quickSprayOrder(
  List<BottleSnapshot> bottles,
  List<UsageEntryWithBottle> last30Days,
) {
  final ml = _mlByBottle(last30Days);
  return bottles.where((b) => b.isActive).toList()..sort((a, b) {
    final byUse = (ml[b.bottleId] ?? 0).compareTo(ml[a.bottleId] ?? 0);
    return byUse != 0
        ? byUse
        : a.label.toLowerCase().compareTo(b.label.toLowerCase());
  });
}

List<BottleSnapshot> topUsed(
  List<BottleSnapshot> bottles,
  List<UsageEntryWithBottle> usage, {
  int limit = 3,
}) {
  final ml = _mlByBottle(usage);
  return quickSprayOrder(
    bottles,
    usage,
  ).where((b) => (ml[b.bottleId] ?? 0) > 0).take(limit).toList();
}

List<BottleSnapshot> almostEmpty(
  List<BottleSnapshot> bottles,
  Map<int, DepletionEstimate?> estimates,
) => [
  for (final b in bottles)
    if (b.isActive &&
        b.isFull &&
        (b.remainingFraction <= kAlmostEmptyFraction ||
            (estimates[b.bottleId]?.daysLeft ?? kAlmostEmptyDays + 1) <=
                kAlmostEmptyDays))
      b,
];
