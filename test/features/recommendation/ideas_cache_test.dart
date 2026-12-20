import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/catalog/catalog_database.dart';
import 'package:parfum_application_1/core/catalog/catalog_perfume.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/recommendation/data/ideas_cache_store.dart';
import 'package:parfum_application_1/features/recommendation/domain/ranking.dart';
import 'package:parfum_application_1/features/recommendation/domain/recommender.dart';
import 'package:parfum_application_1/features/recommendation/ui/recommendation_providers.dart';

import '../../helpers/snapshots.dart';
import '../../helpers/test_app.dart';

CatalogPerfume perfume(int id, String name) => CatalogPerfume(
  id: id,
  name: name,
  brand: 'Merek',
  gender: 'unisex',
  brandGroup: BrandGroup.lokal,
  ratingCount: 10,
  priceIdr: 500000,
  sizeMl: 50,
  seasons: (winter: 0.1, spring: 0.2, summer: 0.6, autumn: 0.1),
  popularityScore: 0.5,
  isPopular: true,
  accords: rankedAccords(['citrus', 'fresh']),
  notes: const {
    NoteLayer.top: ['bergamot'],
  },
  searchKey: '$name merek'.toLowerCase(),
);

Recommendation rec(int id, String name, String reason) =>
    Recommendation(perfume: perfume(id, name), score: 0.5, reason: reason);

void main() {
  late Directory dir;
  late IdeasCacheStore store;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('ideas_cache_test');
    store = IdeasCacheStore(File('${dir.path}/ideas_cache.json'));
  });

  tearDown(() => dir.deleteSync(recursive: true));

  test('store round-trips a recommendation', () async {
    await store.write('similar|*|*', [rec(7, 'Satu', 'alasan')]);
    final again = IdeasCacheStore(File('${dir.path}/ideas_cache.json'));
    final read = (await again.read('similar|*|*'))!.single;
    expect(read.reason, 'alasan');
    expect(read.perfume.id, 7);
    expect(read.perfume.name, 'Satu');
    expect(read.perfume.priceIdr, 500000);
    expect(read.perfume.seasons!.summer, 0.6);
    expect(read.perfume.accords, rankedAccords(['citrus', 'fresh']));
    expect(read.perfume.notes[NoteLayer.top], ['bergamot']);
    expect(read.perfume.searchKey, 'satu merek');
    expect(await again.read('fresh|*|*'), isNull);
  });

  test('broken or foreign-version file reads as empty', () async {
    await File('${dir.path}/ideas_cache.json').writeAsString('{rusak');
    expect(await store.read('similar|*|*'), isNull);
    await File(
      '${dir.path}/ideas_cache.json',
    ).writeAsString('{"v": ${kCatalogVersion + 1}, "entries": {}}');
    expect(
      await IdeasCacheStore(File('${dir.path}/ideas_cache.json')).read('a'),
      isNull,
    );
  });

  test('only the newest entries are kept', () async {
    for (var i = 0; i < 15; i++) {
      await store.write('key$i', [rec(i, 'P$i', 'r')]);
    }
    final again = IdeasCacheStore(File('${dir.path}/ideas_cache.json'));
    expect(await again.read('key0'), isNull);
    expect(await again.read('key14'), isNotNull);
  });

  test('stillEligible drops ideas already owned or in the try list', () {
    final job = RankingJob(
      fresh: false,
      bottles: [snap(name: 'Dua', brand: 'Merek', catalogId: 2)],
      usage: const [],
      favorites: const {},
      weekAgo: DateTime(2026, 12, 13),
      excluded: const {3},
      liked: const [],
      disliked: const [],
    );
    final kept = stillEligible([
      rec(1, 'Satu', 'a'),
      rec(2, 'Dua', 'b'),
      rec(3, 'Tiga', 'c'),
    ], job);
    expect(kept.map((r) => r.perfume.name), ['Satu']);
  });

  test('saved ideas are emitted first, then replaced by fresh ones', () async {
    await store.write('similar|*|*', [rec(1, 'Lama', 'dari cache')]);
    final dbs = await TestDbs.create();
    addTearDown(dbs.close);
    final container = ProviderContainer(
      overrides: [
        ...dbs.overrides,
        ideasCacheStoreProvider.overrideWith((ref) async => store),
        rankingRunnerProvider.overrideWithValue(
          (job) async => [rec(9, 'Baru', 'baru dihitung')],
        ),
      ],
    );
    addTearDown(container.dispose);

    final seen = <List<String>>[];
    final sub = container.listen(
      recommendationsProvider((gender: null, group: null, fresh: false)),
      (_, next) {
        final v = next.value;
        if (v != null) seen.add([for (final r in v) r.reason]);
      },
    );
    addTearDown(sub.close);
    await container.read(
      recommendationsProvider((gender: null, group: null, fresh: false)).future,
    );
    for (var i = 0; i < 20 && seen.length < 2; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(seen.first, ['dari cache']);
    expect(seen.last, ['baru dihitung']);
    final saved = (await store.read('similar|*|*'))!;
    expect(saved.single.reason, 'baru dihitung');
  });
}
