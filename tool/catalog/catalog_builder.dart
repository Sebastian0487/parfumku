import 'dart:convert';

import 'package:csv/csv.dart';
import 'package:drift/drift.dart';
import 'package:parfum_application_1/core/catalog/catalog_database.dart';
import 'package:parfum_application_1/core/catalog/search_key.dart';
import 'package:parfum_application_1/core/catalog/stable_catalog_id.dart';
import 'package:parfum_application_1/core/domain/scent.dart';

import 'csv_mapping.dart';

export 'csv_mapping.dart' show CatalogSource;

class RawCatalogRow {
  const RawCatalogRow({
    required this.name,
    required this.brand,
    this.country,
    this.gender,
    this.ratingValue,
    required this.ratingCount,
    this.priceIdr,
    this.sizeMl,
    this.year,
    this.longevity,
    this.sillage,
    this.seasons,
    required this.accords,
    required this.notes,
  });

  final String name;
  final String brand;
  final String? country;
  final String? gender;
  final double? ratingValue;
  final int ratingCount;
  final int? priceIdr;
  final double? sizeMl;
  final int? year;
  final double? longevity;
  final double? sillage;
  final Seasons? seasons;
  final List<String> accords;
  final Map<NoteLayer, List<String>> notes;

  Iterable<String> get allNotes => notes.values.expand((n) => n);
}

class BuiltPerfume {
  BuiltPerfume({
    required this.name,
    required this.brand,
    this.country,
    this.gender,
    this.ratingValue,
    required this.ratingCount,
    this.priceIdr,
    this.sizeMl,
    this.year,
    this.longevity,
    this.sillage,
    this.seasons,
    required this.brandGroup,
    required this.accords,
    required this.notes,
    this.isCurated = false,
    this.curatedPopular = false,
    this.listedInStore = false,
    this.accordsInferred = false,
  });

  final String name;
  final String brand;
  final String? country;
  final String? gender;
  final double? ratingValue;
  final int ratingCount;
  final int? priceIdr;
  final double? sizeMl;
  final int? year;
  final double? longevity;
  final double? sillage;
  final Seasons? seasons;
  final BrandGroup brandGroup;
  final List<String> accords;
  final Map<NoteLayer, List<String>> notes;
  final bool isCurated;
  final bool curatedPopular;
  final bool listedInStore;
  final bool accordsInferred;
  bool isPopular = false;
  double popularityScore = 0;

  String get key => foldForSearch('$name $brand');
  Iterable<String> get allNotes => notes.values.expand((n) => n);
}

String decodeCsvBytes(List<int> bytes) {
  var data = bytes;
  if (data.length >= 3 &&
      data[0] == 0xEF &&
      data[1] == 0xBB &&
      data[2] == 0xBF) {
    data = data.sublist(3);
  }
  try {
    return utf8.decode(data);
  } on FormatException {
    return latin1.decode(data);
  }
}

List<Map<String, String>> readCsvRows(String content) {
  final table = Csv(fieldDelimiter: ',', autoDetect: false).decode(content);
  if (table.isEmpty) return [];
  final header = table.first.map((h) => h.toString().trim()).toList();
  return [
    for (final row in table.skip(1))
      if (row.any((v) => v.toString().trim().isNotEmpty))
        {
          for (var i = 0; i < header.length; i++)
            header[i]: i < row.length ? row[i].toString().trim() : '',
        },
  ];
}

CatalogSource? detectFormat(Iterable<String> header) {
  final columns = header.toSet();
  if (columns.containsAll([
    FragranticaFullColumns.slug,
    FragranticaFullColumns.voteCount,
  ])) {
    return CatalogSource.fragranticaFull;
  }
  if (columns.containsAll([FragranticaColumns.name, FragranticaColumns.url])) {
    return CatalogSource.fragrantica;
  }
  if (columns.containsAll([
    LocalColumns.name,
    LocalColumns.brand,
    LocalColumns.top,
  ])) {
    return CatalogSource.local;
  }
  return null;
}

String _titleCaseIfLower(String text) {
  final clean = text.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (clean != clean.toLowerCase()) return clean;
  return clean
      .split(' ')
      .map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1))
      .join(' ');
}

List<String> _splitNotes(String? value) => (value ?? '')
    .split(RegExp(r',|\s+and\s+'))
    .map((s) => s.trim().replaceAll(RegExp(r'\.+$'), '').toLowerCase())
    .where((s) => s.isNotEmpty && s != 'unknown')
    .toList();

int _parseCount(String? value) =>
    int.tryParse((value ?? '').replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

final _urlPattern = RegExp(r'/perfume/([^/]+)/([^/]+)-\d+\.html');
final _pyramidPattern = RegExp(
  r'Top notes? (?:is|are) (.+?); middle notes? (?:is|are) (.+?); '
  r'base notes? (?:is|are) (.+?)\.(?:\s|$)',
);
final _accordPattern = RegExp(r"'([^']+)'");

RawCatalogRow? parseFragranticaRow(Map<String, String> row) {
  final url = _urlPattern.firstMatch(row[FragranticaColumns.url] ?? '');
  if (url == null) return null;
  final brand = url.group(1)!.replaceAll('-', ' ');
  final genderText = (row[FragranticaColumns.gender] ?? '').trim();

  var name = (row[FragranticaColumns.name] ?? '').trim();
  if (genderText.isNotEmpty && name.endsWith(genderText)) {
    name = name.substring(0, name.length - genderText.length).trim();
  }
  if (name.toLowerCase().endsWith(' ${brand.toLowerCase()}')) {
    name = name.substring(0, name.length - brand.length - 1).trim();
  } else {
    name = url.group(2)!.replaceAll('-', ' ');
  }
  if (name.isEmpty) return null;

  final pyramid = _pyramidPattern.firstMatch(
    row[FragranticaColumns.description] ?? '',
  );
  return RawCatalogRow(
    name: name,
    brand: brand,
    gender: kFragranticaGender[genderText],
    ratingValue: double.tryParse(row[FragranticaColumns.ratingValue] ?? ''),
    ratingCount: _parseCount(row[FragranticaColumns.ratingCount]),
    accords: [
      for (final m in _accordPattern.allMatches(
        row[FragranticaColumns.accords] ?? '',
      ))
        m.group(1)!.trim().toLowerCase(),
    ].take(kMaxAccords).toList(),
    notes: {
      NoteLayer.top: _splitNotes(pyramid?.group(1)),
      NoteLayer.middle: _splitNotes(pyramid?.group(2)),
      NoteLayer.base: _splitNotes(pyramid?.group(3)),
    },
  );
}

int _bucketTotal(Map<String, String> row, List<String> columns) =>
    columns.fold(0, (sum, c) => sum + _parseCount(row[c]));

/// Rata-rata suara hanya dipercaya bila suaranya cukup; selain itu `null`.
/// Skala mulai dari 1, jadi nilai 0 berarti data rusak.
double? _votedAverage(
  Map<String, String> row,
  String average,
  List<String> buckets,
) {
  if (_bucketTotal(row, buckets) < kMinAggregateVotes) return null;
  final value = double.tryParse(row[average] ?? '');
  return value == null || value < 1 ? null : value;
}

Seasons? _parseSeasons(Map<String, String> row) {
  final votes = [
    for (final s in FragranticaFullColumns.seasons) _parseCount(row[s]),
  ];
  final total = votes.fold(0, (a, b) => a + b);
  if (total < kMinSeasonVotes) return null;
  return (
    winter: votes[0] / total,
    spring: votes[1] / total,
    summer: votes[2] / total,
    autumn: votes[3] / total,
  );
}

/// "citrus:100|green:41" -> [citrus, green], urutan dipertahankan.
List<String> _weightedNames(String? value) => [
  for (final part in (value ?? '').split('|'))
    if (part.trim().isNotEmpty)
      (part.contains(':') ? part.substring(0, part.lastIndexOf(':')) : part)
          .trim()
          .toLowerCase(),
];

RawCatalogRow? parseFragranticaFullRow(Map<String, String> row) {
  final name = (row[FragranticaFullColumns.name] ?? '').trim();
  final brand = (row[FragranticaFullColumns.brand] ?? '').trim();
  if (name.isEmpty || brand.isEmpty) return null;
  final year = int.tryParse(row[FragranticaFullColumns.year] ?? '');
  final votes = _parseCount(row[FragranticaFullColumns.voteCount]);
  return RawCatalogRow(
    name: name,
    brand: brand,
    gender: kFragranticaFullGender[row[FragranticaFullColumns.gender]],
    ratingValue: votes == 0
        ? null
        : double.tryParse(row[FragranticaFullColumns.ratingAvg] ?? ''),
    ratingCount: votes,
    year: year != null && year >= 1700 && year <= 2027 ? year : null,
    longevity: _votedAverage(
      row,
      FragranticaFullColumns.longevityAvg,
      FragranticaFullColumns.longevityBuckets,
    ),
    sillage: _votedAverage(
      row,
      FragranticaFullColumns.sillageAvg,
      FragranticaFullColumns.sillageBuckets,
    ),
    seasons: _parseSeasons(row),
    accords: _weightedNames(
      row[FragranticaFullColumns.accords],
    ).take(kMaxAccords).toList(),
    notes: {
      NoteLayer.top: _weightedNames(row[FragranticaFullColumns.notesTop]),
      NoteLayer.middle: _weightedNames(row[FragranticaFullColumns.notesMiddle]),
      NoteLayer.base: _weightedNames(row[FragranticaFullColumns.notesBase]),
    },
  );
}

RawCatalogRow? parseLocalRow(Map<String, String> row) {
  final name = (row[LocalColumns.name] ?? '').trim();
  final brand = (row[LocalColumns.brand] ?? '').trim();
  if (name.isEmpty || brand.isEmpty) return null;
  final price = _parseCount(row[LocalColumns.price]);
  return RawCatalogRow(
    name: _titleCaseIfLower(name),
    brand: _titleCaseIfLower(brand),
    country: 'Indonesia',
    gender: kLocalGender[(row[LocalColumns.gender] ?? '').trim().toLowerCase()],
    ratingCount: 0,
    priceIdr: price == 0 ? null : price,
    sizeMl: double.tryParse((row[LocalColumns.size] ?? '').trim()),
    accords: const [],
    notes: {
      NoteLayer.top: _splitNotes(row[LocalColumns.top]),
      NoteLayer.middle: _splitNotes(row[LocalColumns.middle]),
      NoteLayer.base: _splitNotes(row[LocalColumns.base]),
    },
  );
}

BrandGroup resolveBrandGroup(
  String brand,
  String? country,
  Map<String, BrandGroup> overrides,
) {
  final override = overrides[foldForSearch(brand)];
  if (override != null) return override;
  if (country == 'Indonesia') return BrandGroup.lokal;
  if (kMiddleEastCountries.contains(country)) return BrandGroup.timurTengah;
  return BrandGroup.designer;
}

Map<String, BrandGroup> parseBrandGroupOverrides(String json) {
  final decoded = jsonDecode(json) as Map<String, dynamic>;
  return {
    for (final entry in decoded.entries)
      for (final brand in (entry.value as List).cast<String>())
        foldForSearch(brand): BrandGroup.fromName(entry.key),
  };
}

BuiltPerfume buildFromRow(
  RawCatalogRow row,
  Map<String, BrandGroup> overrides, {
  List<String>? accords,
  bool listedInStore = false,
  bool accordsInferred = false,
}) => BuiltPerfume(
  name: row.name,
  brand: row.brand,
  country: row.country,
  gender: row.gender,
  ratingValue: row.ratingValue,
  ratingCount: row.ratingCount,
  priceIdr: row.priceIdr,
  sizeMl: row.sizeMl,
  year: row.year,
  longevity: row.longevity,
  sillage: row.sillage,
  seasons: row.seasons,
  brandGroup: resolveBrandGroup(row.brand, row.country, overrides),
  accords: accords ?? row.accords,
  notes: row.notes,
  listedInStore: listedInStore,
  accordsInferred: accordsInferred,
);

List<BuiltPerfume> parseCurated(String json) {
  final entries = (jsonDecode(json) as List).cast<Map<String, dynamic>>();
  return [
    for (final e in entries)
      BuiltPerfume(
        name: e['name'] as String,
        brand: e['brand'] as String,
        gender: e['gender'] as String?,
        ratingCount: 0,
        brandGroup: BrandGroup.fromName(e['group'] as String),
        accords: (e['accords'] as List).cast<String>(),
        notes: {
          for (final layer in NoteLayer.values)
            layer:
                ((e['notes'] as Map<String, dynamic>?)?[layer.name] as List? ??
                        const [])
                    .cast<String>(),
        },
        isCurated: true,
        curatedPopular: e['popular'] as bool? ?? false,
      ),
  ];
}

List<BuiltPerfume> dedupeByKey(Iterable<BuiltPerfume> items) {
  final byKey = <String, BuiltPerfume>{};
  for (final p in items) {
    byKey.putIfAbsent(p.key, () => p);
  }
  return byKey.values.toList();
}

/// Parfum lokal yang juga ada di Fragrantica: data toko mengisi kolom yang
/// kosong saja, suara dan data Fragrantica tetap dipakai. Jalankan setelah
/// [assignPopularity] agar peringkat popularitas tidak ikut berubah.
List<BuiltPerfume> fillGapsFromLocal(
  List<BuiltPerfume> base,
  List<BuiltPerfume> local,
) {
  final byKey = {for (final l in dedupeByKey(local)) l.key: l};
  return [
    for (final p in base)
      if (byKey[p.key] case final l? when !p.listedInStore)
        BuiltPerfume(
            name: p.name,
            brand: p.brand,
            country: p.country ?? l.country,
            gender: p.gender ?? l.gender,
            ratingValue: p.ratingValue,
            ratingCount: p.ratingCount,
            priceIdr: p.priceIdr ?? l.priceIdr,
            sizeMl: p.sizeMl ?? l.sizeMl,
            year: p.year,
            longevity: p.longevity,
            sillage: p.sillage,
            seasons: p.seasons,
            brandGroup: p.brandGroup,
            accords: p.accords.isEmpty ? l.accords : p.accords,
            notes: p.allNotes.isEmpty ? l.notes : p.notes,
            isCurated: p.isCurated,
            curatedPopular: p.curatedPopular,
            listedInStore: true,
            accordsInferred: p.accords.isEmpty
                ? l.accordsInferred
                : p.accordsInferred,
          )
          ..isPopular = p.isPopular
          ..popularityScore = p.popularityScore
      else
        p,
  ];
}

List<BuiltPerfume> mergeCurated(
  List<BuiltPerfume> base,
  List<BuiltPerfume> curated,
) {
  final byKey = {for (final p in base) p.key: p};
  for (final c in curated) {
    final existing = byKey[c.key];
    byKey[c.key] = existing == null
        ? c
        : BuiltPerfume(
            name: c.name,
            brand: c.brand,
            country: existing.country,
            gender: c.gender ?? existing.gender,
            ratingValue: existing.ratingValue,
            ratingCount: existing.ratingCount,
            priceIdr: existing.priceIdr,
            sizeMl: existing.sizeMl,
            year: existing.year,
            longevity: existing.longevity,
            sillage: existing.sillage,
            seasons: existing.seasons,
            brandGroup: c.brandGroup,
            accords: c.accords,
            notes: c.notes,
            isCurated: true,
            curatedPopular: c.curatedPopular,
            listedInStore: existing.listedInStore,
          );
  }
  return byKey.values.toList();
}

const kStorePopularityScore = 0.5;

void assignPopularity(List<BuiltPerfume> items) {
  final groups = <BrandGroup, List<BuiltPerfume>>{};
  for (final p in items) {
    if (p.isCurated) {
      p.isPopular = p.curatedPopular;
      p.popularityScore = p.curatedPopular ? 1.0 : 0.5;
    } else if (p.listedInStore && p.ratingCount == 0) {
      p.isPopular = true;
      p.popularityScore = kStorePopularityScore;
    } else {
      groups.putIfAbsent(p.brandGroup, () => []).add(p);
    }
  }
  for (final members in groups.values) {
    members.sort((a, b) => a.ratingCount.compareTo(b.ratingCount));
    final n = members.length;
    var firstIndexOfCount = 0;
    for (var i = 0; i < n; i++) {
      if (i > 0 && members[i].ratingCount != members[i - 1].ratingCount) {
        firstIndexOfCount = i;
      }
      final p = members[i];
      p.popularityScore = n == 1 ? 1.0 : firstIndexOfCount / (n - 1);
      p.isPopular = p.popularityScore >= 0.6 && p.ratingCount >= 10;
    }
  }
}

List<BuiltPerfume> withoutUnusedNotes(List<BuiltPerfume> items) => [
  for (final p in items)
    if (p.isPopular || p.listedInStore)
      p
    else
      BuiltPerfume(
          name: p.name,
          brand: p.brand,
          country: p.country,
          gender: p.gender,
          ratingValue: p.ratingValue,
          ratingCount: p.ratingCount,
          priceIdr: p.priceIdr,
          sizeMl: p.sizeMl,
          year: p.year,
          longevity: p.longevity,
          sillage: p.sillage,
          seasons: p.seasons,
          brandGroup: p.brandGroup,
          accords: p.accords,
          notes: const {},
          isCurated: p.isCurated,
          curatedPopular: p.curatedPopular,
          listedInStore: p.listedInStore,
          accordsInferred: p.accordsInferred,
        )
        ..isPopular = p.isPopular
        ..popularityScore = p.popularityScore,
];

Future<void> writeCatalog(CatalogDatabase db, List<BuiltPerfume> items) async {
  final seenIds = <int, String>{};
  await db.transaction(() async {
    for (final p in items) {
      final stableId = stableCatalogId(p.key);
      final clash = seenIds[stableId];
      if (clash != null) {
        throw StateError(
          'Nomor katalog bertabrakan: "$clash" dan "${p.key}" ($stableId)',
        );
      }
      seenIds[stableId] = p.key;
      final id = await db
          .into(db.catalogPerfumes)
          .insert(
            CatalogPerfumesCompanion.insert(
              id: Value(stableId),
              name: p.name,
              brand: p.brand,
              country: Value(p.country),
              gender: Value(p.gender),
              ratingValue: Value(p.ratingValue),
              ratingCount: Value(p.ratingCount),
              priceIdr: Value(p.priceIdr),
              sizeMl: Value(p.sizeMl),
              year: Value(p.year),
              longevity: Value(p.longevity),
              sillage: Value(p.sillage),
              seasonWinter: Value(p.seasons?.winter),
              seasonSpring: Value(p.seasons?.spring),
              seasonSummer: Value(p.seasons?.summer),
              seasonAutumn: Value(p.seasons?.autumn),
              brandGroup: p.brandGroup.name,
              isCurated: Value(p.isCurated),
              isPopular: Value(p.isPopular),
              accordsInferred: Value(p.accordsInferred),
              popularityScore: Value(p.popularityScore),
              searchKey: p.key,
            ),
          );
      await db.batch((b) {
        b.insertAll(db.catalogAccords, [
          for (final a in rankedAccords(p.accords))
            CatalogAccordsCompanion.insert(
              perfumeId: id,
              accord: a.accord,
              weight: a.weight,
            ),
        ]);
        b.insertAll(db.catalogNotes, [
          for (final entry in p.notes.entries)
            for (final note in entry.value)
              CatalogNotesCompanion.insert(
                perfumeId: id,
                note: note,
                layer: entry.key.name,
              ),
        ]);
      });
    }
    await db
        .into(db.catalogMeta)
        .insertOnConflictUpdate(
          CatalogMetaCompanion.insert(
            key: 'version',
            value: '$kCatalogVersion',
          ),
        );
  });
}
