import '../../collection/domain/collection_models.dart';
import 'try_item.dart';

/// Sampel/dekan dengan sisa sebanyak ini atau kurang memunculkan kartu keputusan.
const kDecisionFraction = 0.25;

/// Sampel/dekan yang sudah (hampir) habis dan parfumnya belum diberi putusan.
/// Satu wakil per parfum; parfum manual tanpa nomor katalog dilewati karena
/// putusan disimpan di daftar coba yang berkunci nomor katalog.
List<BottleSnapshot> pendingSampleDecisions(
  List<BottleSnapshot> bottles,
  List<TryItem> tryItems,
) {
  final decided = {
    for (final t in tryItems)
      if (t.verdict != null) t.catalogId,
  };
  final seen = <int>{};
  final result = <BottleSnapshot>[];
  for (final b in bottles) {
    if (!b.isSmall || b.catalogId == null) continue;
    if (b.status == BottleStatus.sold) continue;
    final low =
        b.status == BottleStatus.empty ||
        b.remainingFraction <= kDecisionFraction;
    if (!low || decided.contains(b.catalogId)) continue;
    if (seen.add(b.perfumeId)) result.add(b);
  }
  return result;
}
