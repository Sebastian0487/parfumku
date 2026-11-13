import '../../collection/domain/collection_models.dart';
import '../../usage/domain/usage_entry.dart';

const kCollectionWeight = 0.4;
const kUsageWeight = 0.6;

class ScentProfile {
  const ScentProfile({required this.accords, required this.notes});

  final Map<String, double> accords;
  final Map<String, double> notes;

  bool get isEmpty => accords.isEmpty;
}

Map<String, double> _normalize(Map<String, double> raw) {
  final total = raw.values.fold<double>(0, (s, v) => s + v);
  if (total <= 0) return {};
  return {for (final e in raw.entries) e.key: e.value / total};
}

Map<String, double> _blend(
  Map<String, double> collection,
  Map<String, double> usage,
) {
  if (usage.isEmpty) return collection;
  return {
    for (final key in {...collection.keys, ...usage.keys})
      key:
          kCollectionWeight * (collection[key] ?? 0) +
          kUsageWeight * (usage[key] ?? 0),
  };
}

Iterable<String> _allNotes(BottleSnapshot b) => b.notes.values.expand((n) => n);

ScentProfile buildScentProfile({
  required List<BottleSnapshot> bottles,
  required List<UsageEntryWithBottle> recentUsage,
}) {
  final active = {
    for (final b in bottles)
      if (b.isActive) b.bottleId: b,
  };

  final collectionAccords = <String, double>{};
  final collectionNotes = <String, double>{};
  for (final b in active.values) {
    for (final a in b.accords) {
      collectionAccords[a.accord] =
          (collectionAccords[a.accord] ?? 0) + a.weight;
    }
    for (final n in _allNotes(b)) {
      collectionNotes[n] = (collectionNotes[n] ?? 0) + 1;
    }
  }

  final usageAccords = <String, double>{};
  final usageNotes = <String, double>{};
  for (final u in recentUsage) {
    final b = active[u.bottleId];
    if (b == null) continue;
    for (final a in b.accords) {
      usageAccords[a.accord] =
          (usageAccords[a.accord] ?? 0) + u.entry.ml * a.weight;
    }
    for (final n in _allNotes(b)) {
      usageNotes[n] = (usageNotes[n] ?? 0) + u.entry.ml;
    }
  }

  return ScentProfile(
    accords: _blend(_normalize(collectionAccords), _normalize(usageAccords)),
    notes: _blend(_normalize(collectionNotes), _normalize(usageNotes)),
  );
}
