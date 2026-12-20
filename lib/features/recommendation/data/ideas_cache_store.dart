import 'dart:convert';
import 'dart:io';

import '../../../core/catalog/catalog_database.dart';
import '../../../core/catalog/catalog_perfume.dart';
import '../../../core/domain/scent.dart';
import '../domain/recommender.dart';

const _maxEntries = 12;

/// Hasil ide terakhir per tab dan filter, disimpan di satu berkas JSON supaya
/// menu Coba langsung menampilkan sesuatu sementara perhitungan baru berjalan.
/// Dibuang bila versi katalog berubah.
class IdeasCacheStore {
  IdeasCacheStore(this._file);

  final File _file;
  Map<String, dynamic>? _entries;

  Future<Map<String, dynamic>> _load() async {
    final loaded = _entries;
    if (loaded != null) return loaded;
    var entries = <String, dynamic>{};
    try {
      if (await _file.exists()) {
        final json = jsonDecode(await _file.readAsString());
        if (json is Map<String, dynamic> && json['v'] == kCatalogVersion) {
          entries = Map<String, dynamic>.from(json['entries'] as Map);
        }
      }
    } catch (_) {
      entries = {};
    }
    return _entries = entries;
  }

  Future<List<Recommendation>?> read(String key) async {
    try {
      final entry = (await _load())[key];
      if (entry == null) return null;
      return [
        for (final item in (entry['items'] as List))
          _recommendationFromJson(item as Map<String, dynamic>),
      ];
    } catch (_) {
      return null;
    }
  }

  Future<void> write(String key, List<Recommendation> items) async {
    try {
      final entries = await _load();
      entries[key] = {
        'at': DateTime.now().toIso8601String(),
        'items': [for (final r in items) _recommendationToJson(r)],
      };
      if (entries.length > _maxEntries) {
        final oldest = entries.entries.reduce(
          (a, b) =>
              (a.value['at'] as String).compareTo(b.value['at'] as String) <= 0
              ? a
              : b,
        );
        entries.remove(oldest.key);
      }
      await _file.writeAsString(jsonEncode({'v': kCatalogVersion, 'entries': entries}));
    } catch (_) {
      // Cache gagal ditulis: tidak masalah, hanya kehilangan percepatan.
    }
  }
}

Map<String, dynamic> _recommendationToJson(Recommendation r) => {
  'score': r.score,
  'reason': r.reason,
  'p': _perfumeToJson(r.perfume),
};

Recommendation _recommendationFromJson(Map<String, dynamic> j) =>
    Recommendation(
      perfume: _perfumeFromJson(j['p'] as Map<String, dynamic>),
      score: (j['score'] as num).toDouble(),
      reason: j['reason'] as String,
    );

Map<String, dynamic> _perfumeToJson(CatalogPerfume p) => {
  'id': p.id,
  'name': p.name,
  'brand': p.brand,
  'gender': p.gender,
  'group': p.brandGroup.name,
  'rating': p.ratingCount,
  'price': p.priceIdr,
  'size': p.sizeMl,
  'year': p.year,
  'longevity': p.longevity,
  'sillage': p.sillage,
  'seasons': p.seasons == null
      ? null
      : [
          p.seasons!.winter,
          p.seasons!.spring,
          p.seasons!.summer,
          p.seasons!.autumn,
        ],
  'popularity': p.popularityScore,
  'popular': p.isPopular,
  'inferred': p.accordsInferred,
  'key': p.searchKey,
  'accords': [
    for (final a in p.accords) [a.accord, a.weight],
  ],
  'notes': {
    for (final e in p.notes.entries) e.key.name: e.value,
  },
};

CatalogPerfume _perfumeFromJson(Map<String, dynamic> j) {
  final seasons = j['seasons'] as List?;
  return CatalogPerfume(
    id: j['id'] as int,
    name: j['name'] as String,
    brand: j['brand'] as String,
    gender: j['gender'] as String?,
    brandGroup: BrandGroup.fromName(j['group'] as String),
    ratingCount: j['rating'] as int,
    priceIdr: j['price'] as int?,
    sizeMl: (j['size'] as num?)?.toDouble(),
    year: j['year'] as int?,
    longevity: (j['longevity'] as num?)?.toDouble(),
    sillage: (j['sillage'] as num?)?.toDouble(),
    seasons: seasons == null
        ? null
        : (
            winter: (seasons[0] as num).toDouble(),
            spring: (seasons[1] as num).toDouble(),
            summer: (seasons[2] as num).toDouble(),
            autumn: (seasons[3] as num).toDouble(),
          ),
    popularityScore: (j['popularity'] as num).toDouble(),
    isPopular: j['popular'] as bool,
    accordsInferred: j['inferred'] as bool,
    searchKey: j['key'] as String?,
    accords: [
      for (final a in (j['accords'] as List))
        AccordWeight((a as List)[0] as String, (a[1] as num).toDouble()),
    ],
    notes: {
      for (final e in (j['notes'] as Map<String, dynamic>).entries)
        NoteLayer.fromName(e.key): [for (final n in (e.value as List)) n as String],
    },
  );
}
