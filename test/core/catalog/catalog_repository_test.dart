import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/catalog/catalog_database.dart';
import 'package:parfum_application_1/core/catalog/catalog_repository.dart';
import 'package:parfum_application_1/core/domain/scent.dart';

import '../../../tool/catalog/catalog_builder.dart';

BuiltPerfume _p(
  String name,
  String brand, {
  int count = 100,
  bool popular = true,
  List<String> accords = const ['citrus'],
}) => BuiltPerfume(
  name: name,
  brand: brand,
  ratingCount: count,
  brandGroup: BrandGroup.designer,
  accords: accords,
  notes: const {
    NoteLayer.top: ['bergamot'],
    NoteLayer.base: ['ambroxan'],
  },
)..isPopular = popular;

void main() {
  late CatalogDatabase db;
  late CatalogRepository repo;

  setUp(() async {
    db = CatalogDatabase(NativeDatabase.memory());
    await writeCatalog(db, [
      _p('Sauvage', 'Dior', count: 25000, accords: ['citrus', 'aromatic']),
      _p('Côte d Azur', 'Azur House', count: 50),
      _p('Obscure', 'Nobody', count: 3, popular: false),
      _p('No Accords', 'Nobody', count: 500, accords: const []),
    ]);
    repo = CatalogRepository(db);
  });

  tearDown(() => db.close());

  test('search finds by partial name', () async {
    final results = await repo.search('sauvage');
    expect(results.map((p) => p.name), ['Sauvage']);
    expect(results.single.accords.first, const AccordWeight('citrus', 1.0));
    expect(results.single.notes[NoteLayer.top], ['bergamot']);
  });

  test('search matches every word across brand and name', () async {
    expect((await repo.search('dior sauv')).map((p) => p.name), ['Sauvage']);
    expect(await repo.search('dior azur'), isEmpty);
  });

  test('search ignores accents', () async {
    expect((await repo.search('cote')).map((p) => p.name), ['Côte d Azur']);
  });

  test('search needs at least two characters', () async {
    expect(await repo.search('s'), isEmpty);
  });

  test('getById returns the perfume with accords', () async {
    final first = (await repo.search('sauvage')).single;
    final byId = await repo.getById(first.id);
    expect(byId?.brand, 'Dior');
    expect(byId?.accords, hasLength(2));
  });

  test('recommendation candidates are popular and have accords', () async {
    final names = (await repo.loadRecommendationCandidates()).map(
      (p) => p.name,
    );
    expect(names, containsAll(['Sauvage', 'Côte d Azur']));
    expect(names, isNot(contains('Obscure')));
    expect(names, isNot(contains('No Accords')));
  });

  test('getByIds returns known ids only', () async {
    final sauvage = (await repo.search('sauvage')).single;
    final byIds = await repo.getByIds([sauvage.id, 99999]);
    expect(byIds.keys, [sauvage.id]);
    expect(byIds[sauvage.id]!.accords, hasLength(2));
    expect(await repo.getByIds(const []), isEmpty);
  });

  test('accordsInferred round-trips', () async {
    final inferred = BuiltPerfume(
      name: 'Glitch',
      brand: 'Mykonos',
      brandGroup: BrandGroup.lokal,
      ratingCount: 0,
      accords: const ['woody'],
      notes: const {},
      accordsInferred: true,
    )..isPopular = true;
    await writeCatalog(db, [inferred]);
    expect((await repo.search('glitch')).single.accordsInferred, isTrue);
    expect((await repo.search('sauvage')).single.accordsInferred, isFalse);
  });

  test('allAccords lists accords by frequency', () async {
    expect((await repo.allAccords()).first, 'citrus');
  });
}
