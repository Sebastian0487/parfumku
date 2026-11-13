import 'dart:math';

import '../../../core/catalog/catalog_perfume.dart';
import '../../../core/catalog/search_key.dart';
import '../../../core/domain/scent.dart';
import '../../collection/domain/collection_models.dart';
import '../../usage/domain/usage_entry.dart';
import 'scent_profile.dart';

const kAccordScoreWeight = 0.75;
const kNoteScoreWeight = 0.25;
const kFavoriteSimilarBonus = 0.15;
const kFavoriteNewBonus = 0.3;
const kRareAccordCount = 3;

class Recommendation {
  const Recommendation({
    required this.perfume,
    required this.score,
    required this.reason,
  });

  final CatalogPerfume perfume;
  final double score;
  final String reason;
}

double cosine(Map<String, double> a, Map<String, double> b) {
  if (a.isEmpty || b.isEmpty) return 0;
  var dot = 0.0;
  for (final e in a.entries) {
    dot += e.value * (b[e.key] ?? 0);
  }
  double norm(Map<String, double> m) =>
      sqrt(m.values.fold<double>(0, (s, v) => s + v * v));
  final denominator = norm(a) * norm(b);
  return denominator == 0 ? 0 : dot / denominator;
}

Map<String, double> _accordMap(List<AccordWeight> accords) => {
  for (final a in accords) a.accord: a.weight,
};

Map<String, double> _noteMap(Map<NoteLayer, List<String>> notes) => {
  for (final n in notes.values.expand((n) => n)) n: 1.0,
};

bool Function(CatalogPerfume) _eligible({
  required List<BottleSnapshot> owned,
  String? gender,
  BrandGroup? groupFilter,
}) {
  final ownedCatalogIds = {
    for (final b in owned)
      if (b.catalogId != null) b.catalogId!,
  };
  final ownedKeys = {
    for (final b in owned) foldForSearch('${b.perfumeName} ${b.brand}'),
  };
  return (c) =>
      !ownedCatalogIds.contains(c.id) &&
      !ownedKeys.contains(foldForSearch('${c.name} ${c.brand}')) &&
      (gender == null || c.gender == gender || c.gender == 'unisex') &&
      (groupFilter == null || c.brandGroup == groupFilter);
}

String _similarReason(
  CatalogPerfume candidate,
  List<BottleSnapshot> owned,
  Set<int> wornThisWeek,
) {
  final candidateAccords = _accordMap(candidate.accords);
  BottleSnapshot? best;
  var bestScore = -1.0;
  for (final b in owned.where((b) => b.isActive && b.accords.isNotEmpty)) {
    final s = cosine(_accordMap(b.accords), candidateAccords);
    if (s > bestScore) {
      bestScore = s;
      best = b;
    }
  }
  if (best == null || bestScore <= 0) return 'Cocok dengan profil aroma Anda';
  final ownedAccords = _accordMap(best.accords);
  final shared = candidateAccords.keys.where(ownedAccords.containsKey).toList()
    ..sort(
      (a, b) => (candidateAccords[b]! + ownedAccords[b]!).compareTo(
        candidateAccords[a]! + ownedAccords[a]!,
      ),
    );
  final where = wornThisWeek.contains(best.perfumeId)
      ? 'yang sering Anda pakai minggu ini'
      : 'di koleksi Anda';
  return 'Mirip ${best.perfumeName} $where (${shared.take(2).join(', ')})';
}

List<Recommendation> recommendSimilar({
  required ScentProfile profile,
  required List<CatalogPerfume> candidates,
  required List<BottleSnapshot> owned,
  required List<UsageEntryWithBottle> last7Days,
  required Set<BrandGroup> favorites,
  String? gender,
  BrandGroup? groupFilter,
  int limit = 30,
}) {
  if (profile.isEmpty) return [];
  final eligible = _eligible(
    owned: owned,
    gender: gender,
    groupFilter: groupFilter,
  );
  final wornThisWeek = {for (final u in last7Days) u.perfumeId};
  final scored = <(CatalogPerfume, double)>[
    for (final c in candidates.where(eligible))
      (
        c,
        kAccordScoreWeight * cosine(profile.accords, _accordMap(c.accords)) +
            kNoteScoreWeight * cosine(profile.notes, _noteMap(c.notes)) +
            (favorites.contains(c.brandGroup) ? kFavoriteSimilarBonus : 0),
      ),
  ]..sort((a, b) => b.$2.compareTo(a.$2));
  return [
    for (final (c, score) in scored.take(limit))
      Recommendation(
        perfume: c,
        score: score,
        reason: _similarReason(c, owned, wornThisWeek),
      ),
  ];
}

List<String> rareAccords(ScentProfile profile) {
  final sorted = [...kCommonAccords]
    ..sort((a, b) {
      final byShare = (profile.accords[a] ?? 0).compareTo(
        profile.accords[b] ?? 0,
      );
      return byShare != 0
          ? byShare
          : kCommonAccords.indexOf(a).compareTo(kCommonAccords.indexOf(b));
    });
  return sorted.take(kRareAccordCount).toList();
}

List<Recommendation> recommendNew({
  required ScentProfile profile,
  required List<CatalogPerfume> candidates,
  required List<BottleSnapshot> owned,
  required Set<BrandGroup> favorites,
  required List<String> rareAccords,
  String? gender,
  BrandGroup? groupFilter,
  int limit = 30,
}) {
  if (profile.isEmpty) return [];
  final eligible = _eligible(
    owned: owned,
    gender: gender,
    groupFilter: groupFilter,
  );
  final rare = rareAccords.toSet();
  final scored = <(CatalogPerfume, double, String)>[
    for (final c in candidates.where(eligible))
      if (c.accords.isNotEmpty && rare.contains(c.accords.first.accord))
        (
          c,
          c.popularityScore +
              (favorites.contains(c.brandGroup) ? kFavoriteNewBonus : 0),
          c.accords.first.accord,
        ),
  ]..sort((a, b) => b.$2.compareTo(a.$2));
  return [
    for (final (c, score, accord) in scored.take(limit))
      Recommendation(
        perfume: c,
        score: score,
        reason: 'Aroma $accord masih jarang di koleksi Anda',
      ),
  ];
}
