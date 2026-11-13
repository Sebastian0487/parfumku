import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/domain/scent.dart';

import '../../tool/catalog/catalog_builder.dart';

void main() {
  late List<Map<String, String>> rows;

  setUpAll(() {
    final bytes = File('test/tool/fixtures/sample.csv').readAsBytesSync();
    rows = readCsvRows(decodeCsvBytes(bytes));
  });

  RawCatalogRow rowNamed(String name) => rows
      .map(parseCsvRow)
      .whereType<RawCatalogRow>()
      .firstWhere((r) => r.name == name);

  group('parseCsvRow', () {
    test('turns slugs into title case and reads comma decimals', () {
      final row = rowNamed('Sauvage');
      expect(row.brand, 'Dior');
      expect(row.ratingValue, 4.1);
      expect(row.ratingCount, 25000);
      expect(row.gender, 'male');
      expect(row.accords, [
        'citrus',
        'aromatic',
        'fresh spicy',
        'amber',
        'musky',
      ]);
      expect(row.notes[NoteLayer.top], ['bergamot', 'pepper']);
      expect(row.notes[NoteLayer.base], ['ambroxan', 'cedar']);
    });

    test('keeps rows without accords (still searchable)', () {
      expect(rowNamed('Mystery').accords, isEmpty);
    });

    test('handles quoted names with apostrophes and accents', () {
      expect(rowNamed("Eau D'issey Pour Homme").ratingValue, 3.6);
      expect(rowNamed('Côte D Azur').accords, ['aquatic', 'fresh']);
    });

    test('rejects rows without name or brand', () {
      expect(parseCsvRow({'Perfume': '', 'Brand': 'x'}), isNull);
      expect(rows.map(parseCsvRow).whereType<RawCatalogRow>(), hasLength(6));
    });
  });

  group('resolveBrandGroup', () {
    test('uses country when no override', () {
      expect(resolveBrandGroup('HMNS', 'Indonesia', {}), BrandGroup.lokal);
      expect(
        resolveBrandGroup('Afnan', 'United Arab Emirates', {}),
        BrandGroup.timurTengah,
      );
      expect(resolveBrandGroup('Dior', 'France', {}), BrandGroup.designer);
    });

    test('override wins, matched on folded brand', () {
      expect(
        resolveBrandGroup('Creed', 'France', {'creed': BrandGroup.niche}),
        BrandGroup.niche,
      );
      expect(
        resolveBrandGroup('Ahmed Al-Maghribi', 'France', {
          'ahmed al maghribi': BrandGroup.timurTengah,
        }),
        BrandGroup.timurTengah,
      );
    });
  });

  group('assignPopularity', () {
    BuiltPerfume item(String name, int count, BrandGroup group) => BuiltPerfume(
      name: name,
      brand: 'B',
      brandGroup: group,
      ratingCount: count,
      accords: const ['woody'],
      notes: const {},
    );

    test('top 40% per group become popular', () {
      final items = [
        for (var i = 1; i <= 10; i++) item('p$i', i * 10, BrandGroup.lokal),
      ];
      assignPopularity(items);
      expect(items.where((p) => p.isPopular).map((p) => p.name), [
        'p7',
        'p8',
        'p9',
        'p10',
      ]);
      expect(items.last.popularityScore, 1.0);
      expect(items.first.popularityScore, 0.0);
    });

    test('percentile is computed inside each group', () {
      final items = [
        item('big', 50000, BrandGroup.designer),
        item('small', 15, BrandGroup.lokal),
      ];
      assignPopularity(items);
      expect(items.every((p) => p.isPopular), isTrue);
    });

    test('rating count below 10 is never popular', () {
      final items = [item('tiny', 9, BrandGroup.lokal)];
      assignPopularity(items);
      expect(items.single.isPopular, isFalse);
    });

    test('curated entries keep their own popular flag', () {
      final curated = BuiltPerfume(
        name: 'C',
        brand: 'B',
        brandGroup: BrandGroup.lokal,
        ratingCount: 0,
        accords: const ['woody'],
        notes: const {},
        isCurated: true,
        curatedPopular: true,
      );
      assignPopularity([curated]);
      expect(curated.isPopular, isTrue);
      expect(curated.popularityScore, 1.0);
    });
  });

  test(
    'mergeCurated replaces an existing CSV entry with the same name+brand',
    () {
      final base = [
        BuiltPerfume(
          name: 'Orgsm',
          brand: 'HMNS',
          brandGroup: BrandGroup.lokal,
          ratingCount: 40,
          accords: const ['woody'],
          notes: const {},
        ),
      ];
      final curated = [
        BuiltPerfume(
          name: 'ORGSM',
          brand: 'hmns',
          brandGroup: BrandGroup.lokal,
          ratingCount: 0,
          accords: const ['warm spicy', 'oud'],
          notes: const {},
          isCurated: true,
          curatedPopular: true,
        ),
      ];
      final merged = mergeCurated(base, curated);
      expect(merged, hasLength(1));
      expect(merged.single.accords, ['warm spicy', 'oud']);
      expect(merged.single.isCurated, isTrue);
      expect(merged.single.ratingCount, 40);
    },
  );
}
