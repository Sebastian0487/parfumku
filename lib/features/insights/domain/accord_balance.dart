import '../../../core/domain/scent.dart';
import '../../collection/domain/collection_models.dart';

const kSurplusMinShare = 0.30;
const kSurplusMinRemaining = 0.70;
const kSurplusMinBottles = 3;
const kSuggestedAccordCount = 2;

class AccordSurplus {
  const AccordSurplus({
    required this.accord,
    required this.bottleCount,
    required this.share,
    required this.avgRemainingFraction,
    required this.suggestedAccords,
  });

  final String accord;
  final int bottleCount;
  final double share;
  final double avgRemainingFraction;
  final List<String> suggestedAccords;
}

List<AccordSurplus> findSurplusAccords(List<BottleSnapshot> bottles) {
  final active = bottles.where((b) => b.isActive && b.isFull).toList();
  if (active.length < kSurplusMinBottles) return [];

  final byMain = <String, List<BottleSnapshot>>{};
  for (final b in active) {
    final main = b.mainAccord;
    if (main != null) byMain.putIfAbsent(main, () => []).add(b);
  }

  final occurrences = <String, int>{};
  for (final b in active) {
    for (final a in b.accords) {
      occurrences[a.accord] = (occurrences[a.accord] ?? 0) + 1;
    }
  }

  final result = <AccordSurplus>[];
  for (final entry in byMain.entries) {
    final share = entry.value.length / active.length;
    final avgRemaining =
        entry.value.fold<double>(0, (s, b) => s + b.remainingFraction) /
        entry.value.length;
    if (share < kSurplusMinShare || avgRemaining < kSurplusMinRemaining) {
      continue;
    }
    final suggestions =
        [
          for (final a in kCommonAccords)
            if (a != entry.key) a,
        ]..sort((a, b) {
          final byCount = (occurrences[a] ?? 0).compareTo(occurrences[b] ?? 0);
          return byCount != 0
              ? byCount
              : kCommonAccords.indexOf(a).compareTo(kCommonAccords.indexOf(b));
        });
    result.add(
      AccordSurplus(
        accord: entry.key,
        bottleCount: entry.value.length,
        share: share,
        avgRemainingFraction: avgRemaining,
        suggestedAccords: suggestions.take(kSuggestedAccordCount).toList(),
      ),
    );
  }
  result.sort((a, b) => b.share.compareTo(a.share));
  return result;
}

Map<String, double> accordShares(List<BottleSnapshot> bottles) {
  final mains = [
    for (final b in bottles)
      if (b.isActive && b.mainAccord != null) b.mainAccord!,
  ];
  if (mains.isEmpty) return {};
  final counts = <String, int>{};
  for (final m in mains) {
    counts[m] = (counts[m] ?? 0) + 1;
  }
  final entries = counts.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  return {for (final e in entries) e.key: e.value / mains.length};
}
