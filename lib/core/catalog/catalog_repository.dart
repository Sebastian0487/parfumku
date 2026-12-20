import 'package:drift/drift.dart';

import '../domain/scent.dart';
import 'catalog_database.dart';
import 'catalog_perfume.dart';
import 'search_key.dart';

class CatalogRepository {
  CatalogRepository(this._db);

  final CatalogDatabase _db;

  Future<List<CatalogPerfume>> search(String query, {int limit = 30}) async {
    final folded = foldForSearch(query);
    if (folded.length < 2) return [];
    final terms = folded.split(' ');
    final rows =
        await (_db.select(_db.catalogPerfumes)
              ..where(
                (t) => terms
                    .map((term) => t.searchKey.like('%$term%'))
                    .reduce((a, b) => a & b),
              )
              ..orderBy([(t) => OrderingTerm.desc(t.ratingCount)])
              ..limit(limit))
            .get();
    return _hydrate(rows);
  }

  Future<CatalogPerfume?> getById(int id) async {
    final row = await (_db.select(
      _db.catalogPerfumes,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return null;
    return (await _hydrate([row])).single;
  }

  Future<Map<int, CatalogPerfume>> getByIds(Iterable<int> ids) async {
    final unique = ids.toSet();
    if (unique.isEmpty) return {};
    final rows = await (_db.select(
      _db.catalogPerfumes,
    )..where((t) => t.id.isIn(unique))).get();
    return {for (final p in await _hydrate(rows)) p.id: p};
  }

  /// Parfum populer berikut accord-nya. [withNotes] false melewati pembacaan
  /// notes (272 ribu baris) untuk penilaian yang tidak memakainya.
  Future<List<CatalogPerfume>> loadRecommendationCandidates({
    bool withNotes = true,
  }) async {
    final rows = await (_db.select(
      _db.catalogPerfumes,
    )..where((t) => t.isPopular.equals(true))).get();
    final accords =
        await (_db.select(_db.catalogAccords).join([
              innerJoin(
                _db.catalogPerfumes,
                _db.catalogPerfumes.id.equalsExp(_db.catalogAccords.perfumeId),
              ),
            ])..where(_db.catalogPerfumes.isPopular.equals(true)))
            .map((r) => r.readTable(_db.catalogAccords))
            .get();
    final notes = withNotes
        ? await (_db.select(_db.catalogNotes).join([
                innerJoin(
                  _db.catalogPerfumes,
                  _db.catalogPerfumes.id.equalsExp(_db.catalogNotes.perfumeId),
                ),
              ])..where(_db.catalogPerfumes.isPopular.equals(true)))
              .map((r) => r.readTable(_db.catalogNotes))
              .get()
        : <CatalogNote>[];
    return _assemble(
      rows,
      accords,
      notes,
    ).where((p) => p.accords.isNotEmpty).toList();
  }

  Future<List<String>> allAccords() async {
    final rows = await _db
        .customSelect(
          'SELECT accord, COUNT(*) AS c FROM catalog_accords '
          'GROUP BY accord ORDER BY c DESC, accord ASC',
          readsFrom: {_db.catalogAccords},
        )
        .get();
    return [for (final r in rows) r.read<String>('accord')];
  }

  Future<List<CatalogPerfume>> _hydrate(List<CatalogPerfumeRow> rows) async {
    if (rows.isEmpty) return [];
    final ids = [for (final r in rows) r.id];
    final accords = await (_db.select(
      _db.catalogAccords,
    )..where((a) => a.perfumeId.isIn(ids))).get();
    final notes = await (_db.select(
      _db.catalogNotes,
    )..where((n) => n.perfumeId.isIn(ids))).get();
    return _assemble(rows, accords, notes);
  }

  List<CatalogPerfume> _assemble(
    List<CatalogPerfumeRow> rows,
    List<CatalogAccord> accords,
    List<CatalogNote> notes,
  ) {
    final accordsById = <int, List<AccordWeight>>{};
    for (final a in accords) {
      accordsById
          .putIfAbsent(a.perfumeId, () => [])
          .add(AccordWeight(a.accord, a.weight));
    }
    final notesById = <int, Map<NoteLayer, List<String>>>{};
    for (final n in notes) {
      notesById
          .putIfAbsent(n.perfumeId, () => {})
          .putIfAbsent(NoteLayer.fromName(n.layer), () => [])
          .add(n.note);
    }
    return [
      for (final r in rows)
        CatalogPerfume(
          id: r.id,
          name: r.name,
          brand: r.brand,
          gender: r.gender,
          brandGroup: BrandGroup.fromName(r.brandGroup),
          ratingCount: r.ratingCount,
          priceIdr: r.priceIdr,
          sizeMl: r.sizeMl,
          year: r.year,
          longevity: r.longevity,
          sillage: r.sillage,
          seasons: r.seasonWinter == null
              ? null
              : (
                  winter: r.seasonWinter!,
                  spring: r.seasonSpring!,
                  summer: r.seasonSummer!,
                  autumn: r.seasonAutumn!,
                ),
          popularityScore: r.popularityScore,
          isPopular: r.isPopular,
          accordsInferred: r.accordsInferred,
          searchKey: r.searchKey,
          accords: (accordsById[r.id] ?? [])
            ..sort((a, b) => b.weight.compareTo(a.weight)),
          notes: notesById[r.id] ?? const {},
        ),
    ];
  }
}
