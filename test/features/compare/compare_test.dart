import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/catalog/catalog_perfume.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/compare/domain/compare.dart';

import '../../helpers/snapshots.dart';

CompareSide side(
  List<String> accords, {
  Map<NoteLayer, List<String>> notes = const {},
}) => CompareSide(
  name: 'N',
  brand: 'B',
  accords: rankedAccords(accords),
  notes: notes,
);

void main() {
  test('identical accords are 100% similar, disjoint ones 0%', () {
    expect(
      compare(side(['woody', 'amber']), side(['woody', 'amber'])).similarity,
      closeTo(1, 1e-9),
    );
    expect(
      compare(side(['citrus']), side(['vanilla'])).similarity,
      closeTo(0, 1e-9),
    );
  });

  test('similarity is null when a side has no accords', () {
    expect(compare(side([]), side(['woody'])).similarity, isNull);
  });

  test('splits shared and unique accords, keeping each side order', () {
    final r = compare(
      side(['woody', 'amber', 'musky']),
      side(['amber', 'rose']),
    );
    expect(r.sharedAccords, ['amber']);
    expect(r.onlyA, ['woody', 'musky']);
    expect(r.onlyB, ['rose']);
  });

  test('shared notes ignore case and layer', () {
    final r = compare(
      side(
        ['woody'],
        notes: {
          NoteLayer.top: ['Bergamot', 'Pink Pepper'],
          NoteLayer.base: ['Musk'],
        },
      ),
      side(
        ['woody'],
        notes: {
          NoteLayer.middle: ['bergamot'],
          NoteLayer.base: ['Amber', 'musk'],
        },
      ),
    );
    expect(r.sharedNotes, ['Bergamot', 'Musk']);
  });

  test('strongestSeason picks the biggest share', () {
    expect(
      strongestSeason((winter: 0.1, spring: 0.2, summer: 0.6, autumn: 0.1)),
      Season.summer,
    );
  });

  group('catalog data is only trusted when the name matches', () {
    CatalogPerfume catalog(String name, String brand) => CatalogPerfume(
      id: 1,
      name: name,
      brand: brand,
      brandGroup: BrandGroup.designer,
      ratingCount: 10,
      longevity: 3.5,
      sillage: 2.5,
      seasons: (winter: 0.1, spring: 0.1, summer: 0.7, autumn: 0.1),
      popularityScore: 0,
      isPopular: false,
      accords: const [],
      notes: const {},
    );

    test('matching name brings longevity, sillage and seasons', () {
      final s = sideFromBottle(
        snap(name: 'Aventus', brand: 'Creed', catalogId: 1),
        catalog('Aventus', 'Creed'),
      );
      expect(s.longevity, 3.5);
      expect(s.seasons, isNotNull);
    });

    test('a shifted catalog number brings nothing', () {
      final s = sideFromBottle(
        snap(name: 'Aventus', brand: 'Creed', catalogId: 1),
        catalog('Sauvage', 'Dior'),
      );
      expect(s.longevity, isNull);
      expect(s.seasons, isNull);
    });
  });

  test('price per ml needs both price and size', () {
    final s = sideFromBottle(snap(sizeMl: 50, purchasePrice: 1000000), null);
    expect(s.pricePerMl, 20000);
    expect(sideFromBottle(snap(), null).pricePerMl, isNull);
  });
}
