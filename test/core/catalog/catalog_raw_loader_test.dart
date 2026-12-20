import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/catalog/catalog_database.dart';
import 'package:parfum_application_1/core/catalog/catalog_raw_loader.dart';
import 'package:parfum_application_1/core/catalog/catalog_repository.dart';
import 'package:parfum_application_1/core/domain/scent.dart';

import '../../../tool/catalog/catalog_builder.dart';

void main() {
  test('raw loader returns the same candidates as the repository', () async {
    final dir = Directory.systemTemp.createTempSync('catalog_raw_loader_test');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/catalog.db');
    final db = CatalogDatabase(NativeDatabase(file));
    await writeCatalog(db, [
      BuiltPerfume(
        name: 'Côte d Azur',
        brand: 'Merek',
        gender: 'unisex',
        ratingCount: 50,
        brandGroup: BrandGroup.lokal,
        accords: const ['citrus', 'fresh'],
        notes: const {
          NoteLayer.top: ['bergamot', 'lemon'],
          NoteLayer.base: ['musk'],
        },
        seasons: (winter: 0.1, spring: 0.2, summer: 0.6, autumn: 0.1),
        longevity: 3.5,
        sillage: 2.5,
      )..isPopular = true,
      BuiltPerfume(
        name: 'Obscure',
        brand: 'Merek',
        ratingCount: 1,
        brandGroup: BrandGroup.niche,
        accords: const ['woody'],
        notes: const {},
      ),
      BuiltPerfume(
        name: 'No Accords',
        brand: 'Merek',
        ratingCount: 50,
        brandGroup: BrandGroup.niche,
        accords: const [],
        notes: const {},
      )..isPopular = true,
    ]);
    final expected = await CatalogRepository(db).loadRecommendationCandidates();
    await db.close();

    final raw = loadRecommendationCandidatesFromFile(file.path);
    expect(raw.map((p) => p.name), expected.map((p) => p.name));
    final a = raw.single;
    final b = expected.single;
    expect(a.id, b.id);
    expect(a.brandGroup, b.brandGroup);
    expect(a.gender, b.gender);
    expect(a.longevity, b.longevity);
    expect(a.seasons, b.seasons);
    expect(a.searchKey, b.searchKey);
    expect(a.accords, b.accords);
    expect(a.notes, b.notes);
    expect(a.popularityScore, b.popularityScore);

    final lean = loadRecommendationCandidatesFromFile(
      file.path,
      withNotes: false,
    );
    expect(lean.single.notes, isEmpty);
    expect(lean.single.accords, a.accords);
  });
}
