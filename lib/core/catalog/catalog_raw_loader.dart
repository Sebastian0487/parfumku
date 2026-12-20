import 'package:sqlite3/sqlite3.dart';

import '../domain/scent.dart';
import 'catalog_perfume.dart';

const _perfumeSql =
    'SELECT id, name, brand, gender, brand_group, rating_count, price_idr, '
    'size_ml, year, longevity, sillage, season_winter, season_spring, '
    'season_summer, season_autumn, popularity_score, accords_inferred, '
    'search_key FROM catalog_perfumes WHERE is_popular = 1';

const _accordSql =
    'SELECT a.perfume_id, a.accord, a.weight FROM catalog_accords a '
    'JOIN catalog_perfumes p ON p.id = a.perfume_id WHERE p.is_popular = 1';

const _noteSql =
    'SELECT n.perfume_id, n.note, n.layer FROM catalog_notes n '
    'JOIN catalog_perfumes p ON p.id = n.perfume_id WHERE p.is_popular = 1';

/// Sama dengan `CatalogRepository.loadRecommendationCandidates`, tetapi
/// membaca langsung dengan sqlite3 tanpa pemetaan Drift per baris, jauh lebih
/// cepat untuk ratusan ribu baris. Hanya untuk dipanggil di isolate latar.
List<CatalogPerfume> loadRecommendationCandidatesFromFile(
  String path, {
  bool withNotes = true,
}) {
  final db = sqlite3.open(path, mode: OpenMode.readOnly);
  try {
    final accords = <int, List<AccordWeight>>{};
    _each(db, _accordSql, (r) {
      accords
          .putIfAbsent(r.columnAt(0) as int, () => [])
          .add(AccordWeight(r.columnAt(1) as String, _d(r.columnAt(2))!));
    });
    final notes = <int, Map<NoteLayer, List<String>>>{};
    if (withNotes) {
      _each(db, _noteSql, (r) {
        notes
            .putIfAbsent(r.columnAt(0) as int, () => {})
            .putIfAbsent(NoteLayer.fromName(r.columnAt(2) as String), () => [])
            .add(r.columnAt(1) as String);
      });
    }
    final result = <CatalogPerfume>[];
    _each(db, _perfumeSql, (r) {
      final id = r.columnAt(0) as int;
      final list = accords[id];
      if (list == null || list.isEmpty) return;
      final winter = _d(r.columnAt(11));
      result.add(
        CatalogPerfume(
          id: id,
          name: r.columnAt(1) as String,
          brand: r.columnAt(2) as String,
          gender: r.columnAt(3) as String?,
          brandGroup: BrandGroup.fromName(r.columnAt(4) as String),
          ratingCount: r.columnAt(5) as int,
          priceIdr: r.columnAt(6) as int?,
          sizeMl: _d(r.columnAt(7)),
          year: r.columnAt(8) as int?,
          longevity: _d(r.columnAt(9)),
          sillage: _d(r.columnAt(10)),
          seasons: winter == null
              ? null
              : (
                  winter: winter,
                  spring: _d(r.columnAt(12))!,
                  summer: _d(r.columnAt(13))!,
                  autumn: _d(r.columnAt(14))!,
                ),
          popularityScore: _d(r.columnAt(15))!,
          isPopular: true,
          accordsInferred: (r.columnAt(16) as int) != 0,
          searchKey: r.columnAt(17) as String,
          accords: list..sort((a, b) => b.weight.compareTo(a.weight)),
          notes: notes[id] ?? const {},
        ),
      );
    });
    return result;
  } finally {
    db.close();
  }
}

double? _d(Object? v) => (v as num?)?.toDouble();

void _each(Database db, String sql, void Function(Row row) onRow) {
  final stmt = db.prepare(sql);
  try {
    final cursor = stmt.selectCursor();
    while (cursor.moveNext()) {
      onRow(cursor.current);
    }
  } finally {
    stmt.close();
  }
}
