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
const kLikedBonus = 0.10;
const kDislikedPenalty = 0.30;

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

/// Syarat sebuah parfum katalog boleh disarankan: belum dimiliki, belum ada di
/// daftar Coba, dan sesuai filter.
bool Function(CatalogPerfume) eligibleFor({
  required List<BottleSnapshot> owned,
  Set<int> excluded = const {},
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
      !excluded.contains(c.id) &&
      !ownedCatalogIds.contains(c.id) &&
      !ownedKeys.contains(c.searchKey ?? foldForSearch('${c.name} ${c.brand}')) &&
      (gender == null || c.gender == gender || c.gender == 'unisex') &&
      (groupFilter == null || c.brandGroup == groupFilter);
}

Map<String, double> feedbackProfile(List<CatalogPerfume> perfumes) {
  final raw = <String, double>{};
  for (final p in perfumes) {
    for (final a in p.accords) {
      raw[a.accord] = (raw[a.accord] ?? 0) + a.weight;
    }
  }
  final total = raw.values.fold<double>(0, (s, v) => s + v);
  if (total <= 0) return {};
  return {for (final e in raw.entries) e.key: e.value / total};
}

double _feedbackAdjustment(
  Map<String, double> candidateAccords,
  Map<String, double> liked,
  Map<String, double> disliked,
) =>
    kLikedBonus * cosine(liked, candidateAccords) -
    kDislikedPenalty * cosine(disliked, candidateAccords);

String _ideaReason(CatalogPerfume candidate, ScentProfile profile) {
  final shared = [
    for (final a in candidate.accords)
      if ((profile.accords[a.accord] ?? 0) > 0) a.accord,
  ]..sort((a, b) => profile.accords[b]!.compareTo(profile.accords[a]!));
  if (shared.isEmpty) return 'Cocok dengan profil aromamu — layak dicium';
  return 'Kamu sering pakai aroma ${shared.take(2).join(' & ')} — layak dicium';
}

List<Recommendation> recommendSimilar({
  required ScentProfile profile,
  required List<CatalogPerfume> candidates,
  required List<BottleSnapshot> owned,
  required List<UsageEntryWithBottle> last7Days,
  required Set<BrandGroup> favorites,
  String? gender,
  BrandGroup? groupFilter,
  Set<int> excludedCatalogIds = const {},
  List<CatalogPerfume> liked = const [],
  List<CatalogPerfume> disliked = const [],
  int limit = 30,
}) {
  if (profile.isEmpty) return [];
  final eligible = eligibleFor(
    owned: owned,
    excluded: excludedCatalogIds,
    gender: gender,
    groupFilter: groupFilter,
  );
  final likedProfile = feedbackProfile(liked);
  final dislikedProfile = feedbackProfile(disliked);
  final scored = <(CatalogPerfume, double)>[];
  for (final c in candidates.where(eligible)) {
    final accordMap = _accordMap(c.accords);
    scored.add((
      c,
      kAccordScoreWeight * cosine(profile.accords, accordMap) +
          kNoteScoreWeight * cosine(profile.notes, _noteMap(c.notes)) +
          (favorites.contains(c.brandGroup) ? kFavoriteSimilarBonus : 0) +
          _feedbackAdjustment(accordMap, likedProfile, dislikedProfile),
    ));
  }
  scored.sort((a, b) => b.$2.compareTo(a.$2));
  return [
    for (final (c, score) in scored.take(limit))
      Recommendation(perfume: c, score: score, reason: _ideaReason(c, profile)),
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
  Set<int> excludedCatalogIds = const {},
  List<CatalogPerfume> liked = const [],
  List<CatalogPerfume> disliked = const [],
  int limit = 30,
}) {
  if (profile.isEmpty) return [];
  final likedProfile = feedbackProfile(liked);
  final dislikedProfile = feedbackProfile(disliked);
  final eligible = eligibleFor(
    owned: owned,
    excluded: excludedCatalogIds,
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
              (favorites.contains(c.brandGroup) ? kFavoriteNewBonus : 0) +
              _feedbackAdjustment(
                _accordMap(c.accords),
                likedProfile,
                dislikedProfile,
              ),
          c.accords.first.accord,
        ),
  ]..sort((a, b) => b.$2.compareTo(a.$2));
  return [
    for (final (c, score, accord) in scored.take(limit))
      Recommendation(
        perfume: c,
        score: score,
        reason: 'Keluar dari kebiasaan: aroma $accord',
      ),
  ];
}
