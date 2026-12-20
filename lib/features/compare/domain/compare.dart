import 'dart:math';

import '../../../core/catalog/catalog_perfume.dart';
import '../../../core/catalog/search_key.dart';
import '../../../core/domain/scent.dart';
import '../../collection/domain/collection_models.dart';

class CompareSide {
  const CompareSide({
    required this.name,
    required this.brand,
    required this.accords,
    required this.notes,
    this.longevity,
    this.sillage,
    this.seasons,
    this.price,
    this.sizeMl,
  });

  final String name;
  final String brand;
  final List<AccordWeight> accords;
  final Map<NoteLayer, List<String>> notes;
  final double? longevity;
  final double? sillage;
  final Seasons? seasons;
  final int? price;
  final double? sizeMl;

  String get label => '$brand $name';

  double? get pricePerMl {
    final p = price;
    final s = sizeMl;
    if (p == null || s == null || s <= 0) return null;
    return p / s;
  }
}

CompareSide sideFromCatalog(CatalogPerfume p) => CompareSide(
  name: p.name,
  brand: p.brand,
  accords: p.accords,
  notes: p.notes,
  longevity: p.longevity,
  sillage: p.sillage,
  seasons: p.seasons,
  price: p.priceIdr,
  sizeMl: p.sizeMl,
);

/// Nomor katalog bisa bergeser bila katalog dibangun ulang, jadi data katalog
/// hanya dipercaya bila nama dan mereknya sama dengan botol koleksi.
bool catalogMatchesBottle(BottleSnapshot b, CatalogPerfume c) =>
    foldForSearch('${c.name} ${c.brand}') ==
    foldForSearch('${b.perfumeName} ${b.brand}');

CompareSide sideFromBottle(BottleSnapshot b, CatalogPerfume? catalog) {
  final trusted = catalog != null && catalogMatchesBottle(b, catalog)
      ? catalog
      : null;
  return CompareSide(
    name: b.perfumeName,
    brand: b.brand,
    accords: b.accords,
    notes: b.notes,
    longevity: trusted?.longevity,
    sillage: trusted?.sillage,
    seasons: trusted?.seasons,
    price: b.purchasePrice,
    sizeMl: b.sizeMl,
  );
}

class CompareResult {
  const CompareResult({
    required this.similarity,
    required this.sharedAccords,
    required this.onlyA,
    required this.onlyB,
    required this.sharedNotes,
  });

  /// 0–1; null bila salah satu parfum belum punya accord.
  final double? similarity;
  final List<String> sharedAccords;
  final List<String> onlyA;
  final List<String> onlyB;
  final List<String> sharedNotes;
}

double? accordSimilarity(List<AccordWeight> a, List<AccordWeight> b) {
  if (a.isEmpty || b.isEmpty) return null;
  final wa = {for (final x in a) x.accord: x.weight};
  final wb = {for (final x in b) x.accord: x.weight};
  var dot = 0.0;
  for (final e in wa.entries) {
    dot += e.value * (wb[e.key] ?? 0);
  }
  final na = sqrt(wa.values.fold<double>(0, (s, v) => s + v * v));
  final nb = sqrt(wb.values.fold<double>(0, (s, v) => s + v * v));
  if (na == 0 || nb == 0) return null;
  return (dot / (na * nb)).clamp(0.0, 1.0);
}

List<String> _noteList(Map<NoteLayer, List<String>> notes) => [
  for (final layer in NoteLayer.values) ...?notes[layer],
];

CompareResult compare(CompareSide a, CompareSide b) {
  final namesA = [for (final x in a.accords) x.accord];
  final namesB = {for (final x in b.accords) x.accord};
  final setA = namesA.toSet();

  final notesB = {for (final n in _noteList(b.notes)) n.trim().toLowerCase()};
  final seen = <String>{};
  final sharedNotes = [
    for (final n in _noteList(a.notes))
      if (notesB.contains(n.trim().toLowerCase()) &&
          seen.add(n.trim().toLowerCase()))
        n.trim(),
  ];

  return CompareResult(
    similarity: accordSimilarity(a.accords, b.accords),
    sharedAccords: [
      for (final n in namesA)
        if (namesB.contains(n)) n,
    ],
    onlyA: [
      for (final n in namesA)
        if (!namesB.contains(n)) n,
    ],
    onlyB: [
      for (final x in b.accords)
        if (!setA.contains(x.accord)) x.accord,
    ],
    sharedNotes: sharedNotes,
  );
}

enum Season {
  spring('Spring'),
  summer('Summer'),
  autumn('Autumn'),
  winter('Winter');

  const Season(this.label);
  final String label;
}

Season strongestSeason(Seasons s) {
  final entries = {
    Season.spring: s.spring,
    Season.summer: s.summer,
    Season.autumn: s.autumn,
    Season.winter: s.winter,
  };
  return entries.entries.reduce((a, b) => b.value > a.value ? b : a).key;
}
