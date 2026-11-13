import 'dart:convert';

import 'package:csv/csv.dart';
import 'package:drift/drift.dart';
import 'package:parfum_application_1/core/catalog/catalog_database.dart';
import 'package:parfum_application_1/core/catalog/search_key.dart';
import 'package:parfum_application_1/core/domain/scent.dart';

import 'csv_mapping.dart';

class RawCatalogRow {
  const RawCatalogRow({
    required this.name,
    required this.brand,
    this.country,
    this.gender,
    this.year,
    this.ratingValue,
    required this.ratingCount,
    required this.accords,
    required this.notes,
  });

  final String name;
  final String brand;
  final String? country;
  final String? gender;
  final int? year;
  final double? ratingValue;
  final int ratingCount;
  final List<String> accords;
  final Map<NoteLayer, List<String>> notes;
}

class BuiltPerfume {
  BuiltPerfume({
    required this.name,
    required this.brand,
    this.country,
    this.gender,
    this.year,
    this.ratingValue,
    required this.ratingCount,
    required this.brandGroup,
    required this.accords,
    required this.notes,
    this.isCurated = false,
    this.curatedPopular = false,
  });

  final String name;
  final String brand;
  final String? country;
  final String? gender;
  final int? year;
  final double? ratingValue;
  final int ratingCount;
  final BrandGroup brandGroup;
  final List<String> accords;
  final Map<NoteLayer, List<String>> notes;
  final bool isCurated;
  final bool curatedPopular;
  bool isPopular = false;
  double popularityScore = 0;

  String get key => foldForSearch('$name $brand');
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
  final table = Csv(
    fieldDelimiter: kCsvDelimiter,
    autoDetect: false,
  ).decode(content);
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

String _titleCase(String slug) {
  final text = slug.replaceAll('-', ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
  if (text != text.toLowerCase()) return text;
  return text
      .split(' ')
      .map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1))
      .join(' ');
}

List<String> _splitList(String? value) => (value ?? '')
    .split(',')
    .map((s) => s.trim().toLowerCase())
    .where((s) => s.isNotEmpty && s != 'unknown')
    .toList();

double? _parseRating(String? value) =>
    double.tryParse((value ?? '').trim().replaceAll(',', '.'));

RawCatalogRow? parseCsvRow(Map<String, String> row) {
  final name = (row[CsvColumns.name] ?? '').trim();
  final brand = (row[CsvColumns.brand] ?? '').trim();
  if (name.isEmpty || brand.isEmpty) return null;
  final country = (row[CsvColumns.country] ?? '').trim();
  return RawCatalogRow(
    name: _titleCase(name),
    brand: _titleCase(brand),
    country: country.isEmpty ? null : country,
    gender: kGenderMap[(row[CsvColumns.gender] ?? '').trim().toLowerCase()],
    year: int.tryParse((row[CsvColumns.year] ?? '').trim()),
    ratingValue: _parseRating(row[CsvColumns.ratingValue]),
    ratingCount:
        int.tryParse(
          (row[CsvColumns.ratingCount] ?? '').replaceAll(RegExp(r'[^0-9]'), ''),
        ) ??
        0,
    accords: [
      for (final column in CsvColumns.accords)
        if ((row[column] ?? '').trim().isNotEmpty)
          row[column]!.trim().toLowerCase(),
    ],
    notes: {
      NoteLayer.top: _splitList(row[CsvColumns.top]),
      NoteLayer.middle: _splitList(row[CsvColumns.middle]),
      NoteLayer.base: _splitList(row[CsvColumns.base]),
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
  Map<String, BrandGroup> overrides,
) => BuiltPerfume(
  name: row.name,
  brand: row.brand,
  country: row.country,
  gender: row.gender,
  year: row.year,
  ratingValue: row.ratingValue,
  ratingCount: row.ratingCount,
  brandGroup: resolveBrandGroup(row.brand, row.country, overrides),
  accords: row.accords,
  notes: row.notes,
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
            year: existing.year,
            ratingValue: existing.ratingValue,
            ratingCount: existing.ratingCount,
            brandGroup: c.brandGroup,
            accords: c.accords,
            notes: c.notes,
            isCurated: true,
            curatedPopular: c.curatedPopular,
          );
  }
  return byKey.values.toList();
}

void assignPopularity(List<BuiltPerfume> items) {
  final groups = <BrandGroup, List<BuiltPerfume>>{};
  for (final p in items) {
    if (p.isCurated) {
      p.isPopular = p.curatedPopular;
      p.popularityScore = p.curatedPopular ? 1.0 : 0.5;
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

Future<void> writeCatalog(CatalogDatabase db, List<BuiltPerfume> items) async {
  await db.transaction(() async {
    for (final p in items) {
      final id = await db
          .into(db.catalogPerfumes)
          .insert(
            CatalogPerfumesCompanion.insert(
              name: p.name,
              brand: p.brand,
              country: Value(p.country),
              gender: Value(p.gender),
              year: Value(p.year),
              ratingValue: Value(p.ratingValue),
              ratingCount: Value(p.ratingCount),
              brandGroup: p.brandGroup.name,
              isCurated: Value(p.isCurated),
              isPopular: Value(p.isPopular),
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
