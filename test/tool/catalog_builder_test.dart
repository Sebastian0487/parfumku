import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/domain/scent.dart';

import '../../tool/catalog/catalog_builder.dart';
import '../../tool/catalog/note_accord_model.dart';

List<Map<String, String>> _rows(String path) =>
    readCsvRows(decodeCsvBytes(File(path).readAsBytesSync()));

void main() {
  group('Fragrantica rows', () {
    late List<RawCatalogRow> rows;
    setUpAll(() {
      rows = _rows(
        'test/tool/fixtures/fra_sample.csv',
      ).map(parseFragranticaRow).whereType<RawCatalogRow>().toList();
    });
    RawCatalogRow named(String n) => rows.firstWhere((r) => r.name == n);

    test('detects the format from the header', () {
      final header = _rows('test/tool/fixtures/fra_sample.csv').first.keys;
      expect(detectFormat(header), CatalogSource.fragrantica);
    });

    test('splits name and brand, keeps punctuation', () {
      expect(named('9pm').brand, 'Afnan');
      expect(named('Black Oudh').brand, 'Al Haramain Perfumes');
      expect(named("L'Homme Ideal").brand, 'Guerlain');
    });

    test('reads gender, rating and thousands-separated count', () {
      final r = named('9pm');
      expect(r.gender, 'male');
      expect(r.ratingValue, 4.5);
      expect(r.ratingCount, 6865);
      expect(named('Black Oudh').gender, 'unisex');
      expect(named("L'Homme Ideal").ratingCount, 0);
    });

    test('keeps the first five accords in order', () {
      expect(named('9pm').accords, [
        'vanilla',
        'amber',
        'warm spicy',
        'cinnamon',
        'sweet',
      ]);
      expect(named('Mystery').accords, isEmpty);
    });

    test('parses note pyramid from the description (plural and singular)', () {
      final r = named('9pm');
      expect(r.notes[NoteLayer.top], [
        'apple',
        'cinnamon',
        'wild lavender',
        'bergamot',
      ]);
      expect(r.notes[NoteLayer.middle], [
        'orange blossom',
        'lily-of-the-valley',
      ]);
      expect(r.notes[NoteLayer.base], [
        'vanilla',
        'tonka bean',
        'amber',
        'patchouli',
      ]);
      expect(named('Black Oudh').notes[NoteLayer.middle], ['oud']);
      expect(named("L'Homme Ideal").notes[NoteLayer.top], isEmpty);
    });
  });

  group('Indonesian local rows', () {
    late List<RawCatalogRow> rows;
    setUpAll(() {
      rows = _rows(
        'test/tool/fixtures/local_sample.csv',
      ).map(parseLocalRow).whereType<RawCatalogRow>().toList();
    });

    test('detects the format from the header', () {
      final header = _rows('test/tool/fixtures/local_sample.csv').first.keys;
      expect(detectFormat(header), CatalogSource.local);
    });

    test('reads name, brand, price, size, gender and notes', () {
      final r = rows.first;
      expect(r.name, 'Glitch');
      expect(r.brand, 'Mykonos');
      expect(r.priceIdr, 249000);
      expect(r.sizeMl, 50);
      expect(r.gender, 'unisex');
      expect(r.country, 'Indonesia');
      expect(r.accords, isEmpty);
      expect(r.notes[NoteLayer.top], [
        'sicilian bergamot',
        'apple',
        'grapefruit',
      ]);
      expect(rows[1].gender, 'female');
      expect(rows[2].priceIdr, isNull);
    });
  });

  group('note → accord model', () {
    final training = [
      RawCatalogRow(
        name: 'A',
        brand: 'X',
        ratingCount: 10,
        accords: const ['vanilla', 'sweet'],
        notes: const {
          NoteLayer.base: ['vanilla', 'tonka bean'],
        },
      ),
      RawCatalogRow(
        name: 'B',
        brand: 'X',
        ratingCount: 10,
        accords: const ['citrus', 'fresh'],
        notes: const {
          NoteLayer.top: ['bergamot', 'lemon'],
        },
      ),
    ];
    final model = NoteAccordModel.train(training, minNoteCount: 1);

    test(
      'prefers accords specific to a note over accords common everywhere',
      () {
        RawCatalogRow row(List<String> accords, List<String> notes) =>
            RawCatalogRow(
              name: 'x',
              brand: 'y',
              ratingCount: 1,
              accords: accords,
              notes: {NoteLayer.base: notes},
            );
        final biased = NoteAccordModel.train([
          row(['woody', 'vanilla'], ['vanilla']),
          row(['woody', 'citrus'], ['bergamot']),
          row(['woody', 'citrus'], ['lemon']),
          row(['woody', 'aromatic'], ['lavender']),
        ], minNoteCount: 1);
        expect(biased.inferAccords(['vanilla']).first, 'vanilla');
      },
    );

    test('ignores notes seen fewer than minNoteCount times', () {
      final strict = NoteAccordModel.train(training, minNoteCount: 2);
      expect(strict.inferAccords(['vanilla']), isEmpty);
    });

    test('infers accords from known notes, best first', () {
      expect(model.inferAccords(['vanilla', 'bergamot', 'vanilla']).take(2), [
        'vanilla',
        'sweet',
      ]);
    });

    test('falls back to the last word of an unknown note', () {
      expect(model.inferAccords(['sicilian bergamot']).first, 'citrus');
    });

    test('unknown notes give no accords', () {
      expect(model.inferAccords(['unobtainium']), isEmpty);
    });
  });

  group('resolveBrandGroup', () {
    test('uses country when no override', () {
      expect(resolveBrandGroup('HMNS', 'Indonesia', {}), BrandGroup.lokal);
      expect(
        resolveBrandGroup('Afnan', 'United Arab Emirates', {}),
        BrandGroup.timurTengah,
      );
      expect(resolveBrandGroup('Dior', null, {}), BrandGroup.designer);
    });

    test('override wins, matched on folded brand', () {
      expect(
        resolveBrandGroup('Creed', null, {'creed': BrandGroup.niche}),
        BrandGroup.niche,
      );
      expect(
        resolveBrandGroup('Ahmed Al-Maghribi', null, {
          'ahmed al maghribi': BrandGroup.timurTengah,
        }),
        BrandGroup.timurTengah,
      );
    });
  });

  group('assignPopularity', () {
    BuiltPerfume item(
      String name,
      int count,
      BrandGroup group, {
      bool store = false,
    }) => BuiltPerfume(
      name: name,
      brand: 'B',
      brandGroup: group,
      ratingCount: count,
      accords: const ['woody'],
      notes: const {},
      listedInStore: store,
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

    test(
      'store-listed perfumes without ratings are available with a neutral score',
      () {
        final items = [item('store', 0, BrandGroup.lokal, store: true)];
        assignPopularity(items);
        expect(items.single.isPopular, isTrue);
        expect(items.single.popularityScore, 0.5);
      },
    );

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
    'mergeCurated replaces an existing entry and keeps price and rating',
    () {
      final base = [
        BuiltPerfume(
          name: 'Orgsm',
          brand: 'HMNS',
          brandGroup: BrandGroup.lokal,
          ratingCount: 40,
          priceIdr: 350000,
          sizeMl: 100,
          accords: const ['woody'],
          notes: const {},
          listedInStore: true,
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
      expect(merged.single.priceIdr, 350000);
    },
  );

  test(
    'withoutUnusedNotes drops notes only for perfumes that are not recommendable',
    () {
      BuiltPerfume p(String name, {required bool popular}) => BuiltPerfume(
        name: name,
        brand: 'B',
        brandGroup: BrandGroup.designer,
        ratingCount: 1,
        accords: const ['woody'],
        notes: const {
          NoteLayer.top: ['bergamot'],
        },
      )..isPopular = popular;
      final result = withoutUnusedNotes([
        p('keep', popular: true),
        p('trim', popular: false),
      ]);
      expect(result.first.notes[NoteLayer.top], ['bergamot']);
      expect(result.last.notes, isEmpty);
      expect(result.last.accords, ['woody']);
      expect(result.last.isPopular, isFalse);
    },
  );

  group('accordsInferred', () {
    BuiltPerfume local({bool popular = true}) => BuiltPerfume(
      name: 'Glitch',
      brand: 'Mykonos',
      brandGroup: BrandGroup.lokal,
      ratingCount: 0,
      accords: const ['woody'],
      notes: const {
        NoteLayer.top: ['bergamot'],
      },
      accordsInferred: true,
    )..isPopular = popular;

    test('curated entries replace inferred accords', () {
      final curated = BuiltPerfume(
        name: 'Glitch',
        brand: 'Mykonos',
        brandGroup: BrandGroup.lokal,
        ratingCount: 0,
        accords: const ['citrus'],
        notes: const {},
        isCurated: true,
        curatedPopular: true,
      );
      expect(
        mergeCurated([local()], [curated]).single.accordsInferred,
        isFalse,
      );
    });

    test('withoutUnusedNotes keeps the flag', () {
      expect(
        withoutUnusedNotes([local(popular: false)]).single.accordsInferred,
        isTrue,
      );
    });
  });

  test('fillGapsFromLocal fills only what the Fragrantica row lacks', () {
    BuiltPerfume rated(Map<NoteLayer, List<String>> notes) => BuiltPerfume(
      name: 'Farhampton',
      brand: 'HMNS',
      brandGroup: BrandGroup.lokal,
      ratingCount: 9,
      accords: const ['woody'],
      notes: notes,
    )..popularityScore = 0.7;
    final local = BuiltPerfume(
      name: 'farhampton',
      brand: 'hmns',
      brandGroup: BrandGroup.lokal,
      ratingCount: 0,
      priceIdr: 369000,
      sizeMl: 100,
      accords: const ['citrus'],
      notes: const {
        NoteLayer.top: ['bergamot'],
      },
      listedInStore: true,
      accordsInferred: true,
    );
    final filled = fillGapsFromLocal([rated(const {})], [local]).single;
    expect(filled.notes[NoteLayer.top], ['bergamot']);
    expect(filled.priceIdr, 369000);
    expect(filled.sizeMl, 100);
    expect(filled.ratingCount, 9);
    expect(filled.isPopular, isFalse);
    expect(filled.popularityScore, 0.7);
    expect(filled.accords, ['woody']);
    expect(filled.accordsInferred, isFalse);
    expect(withoutUnusedNotes([filled]).single.notes, isNotEmpty);

    final own = {
      NoteLayer.base: ['musk'],
    };
    expect(fillGapsFromLocal([rated(own)], [local]).single.notes, own);
  });

  test('dedupeByKey keeps the first entry per name+brand', () {
    final items = dedupeByKey([
      BuiltPerfume(
        name: 'A',
        brand: 'B',
        brandGroup: BrandGroup.lokal,
        ratingCount: 1,
        accords: const ['x'],
        notes: const {},
      ),
      BuiltPerfume(
        name: 'a',
        brand: 'b',
        brandGroup: BrandGroup.lokal,
        ratingCount: 2,
        accords: const ['y'],
        notes: const {},
      ),
    ]);
    expect(items.single.ratingCount, 1);
  });
}
