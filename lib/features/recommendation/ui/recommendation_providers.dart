import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/catalog/catalog_perfume.dart';
import '../../../core/catalog/catalog_raw_loader.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/domain/scent.dart';
import '../../try_list/domain/try_item.dart';
import '../../try_list/ui/try_providers.dart';
import '../../usage/domain/usage_entry.dart';
import '../data/ideas_cache_store.dart';
import '../domain/ranking.dart';
import '../domain/recommender.dart';

typedef RecommendationFilter = ({
  String? gender,
  BrandGroup? group,
  bool fresh,
});

typedef RankingRunner = Future<List<Recommendation>> Function(RankingJob job);

final favoriteGroupsProvider = StreamProvider<Set<BrandGroup>>(
  (ref) => ref.watch(settingsRepositoryProvider).watchFavoriteGroups(),
);

final recentUsageProvider = StreamProvider<List<UsageEntryWithBottle>>(
  (ref) => ref
      .watch(collectionRepositoryProvider)
      .watchUsageSince(DateTime.now().subtract(const Duration(days: 30))),
);

Future<List<Recommendation>> _rankFromFile(RankingJob job, String path) =>
    rankIdeas(
      job,
      ({required withNotes}) async =>
          loadRecommendationCandidatesFromFile(path, withNotes: withNotes),
      log: debugPrint,
    );

/// Menjalankan perhitungan di isolate yang membaca katalog sendiri (langsung
/// dengan sqlite3), sehingga puluhan ribu parfum tidak disalin antar-isolate;
/// hanya hasilnya yang kembali.
Future<List<Recommendation>> rankInIsolate(RankingJob job, String path) =>
    Isolate.run(() => _rankFromFile(job, path));

/// Titik sambung agar tes bisa memakai katalog dalam memori.
final rankingRunnerProvider = Provider<RankingRunner>((ref) {
  return (job) async {
    final file = await ref.read(catalogFileProvider.future);
    return rankInIsolate(job, file.path);
  };
});

/// Penyimpanan hasil ide terakhir; kegagalan membukanya berarti tanpa cache.
final ideasCacheStoreProvider = FutureProvider<IdeasCacheStore?>((ref) async {
  try {
    final dir = await getApplicationSupportDirectory();
    return IdeasCacheStore(File(p.join(dir.path, 'ideas_cache.json')));
  } catch (_) {
    return null;
  }
});

String ideasCacheKey(RecommendationFilter f) =>
    '${f.fresh ? 'fresh' : 'similar'}|${f.gender ?? '*'}|${f.group?.name ?? '*'}';

/// Maksimal [kIdeasLimit] ide untuk satu tab dan filter. Hanya tab yang dibuka
/// yang dihitung. Bila ada hasil tersimpan, itu dipancarkan dulu (tanpa ide yang
/// kini tidak layak), lalu diganti hasil hitungan baru dan disimpan.
final recommendationsProvider =
    StreamProvider.family<List<Recommendation>, RecommendationFilter>((
      ref,
      filter,
    ) async* {
      final bottles = await ref.watch(bottleSnapshotsProvider.future);
      final usage = await ref.watch(recentUsageProvider.future);
      final favorites = await ref.watch(favoriteGroupsProvider.future);
      final tried = await ref.watch(tryItemsProvider.future);
      final catalog = await ref.watch(catalogRepositoryProvider.future);
      final judged = await catalog.getByIds(
        tried.where((t) => t.verdict != null).map((t) => t.catalogId),
      );
      List<CatalogPerfume> withVerdict(TryVerdict v) => [
        for (final t in tried)
          if (t.verdict == v && judged[t.catalogId] != null)
            judged[t.catalogId]!,
      ];

      final job = RankingJob(
        fresh: filter.fresh,
        bottles: bottles,
        usage: usage,
        favorites: favorites,
        weekAgo: DateTime.now().subtract(const Duration(days: 7)),
        excluded: {for (final t in tried) t.catalogId},
        liked: withVerdict(TryVerdict.like),
        disliked: withVerdict(TryVerdict.dislike),
        gender: filter.gender,
        group: filter.group,
      );

      final store = await ref.watch(ideasCacheStoreProvider.future);
      final key = ideasCacheKey(filter);
      final saved = await store?.read(key);
      if (saved != null) {
        final usable = stillEligible(saved, job);
        if (usable.isNotEmpty) yield usable;
      }

      final ranked = await ref.read(rankingRunnerProvider)(job);
      yield ranked;
      await store?.write(key, ranked);
    });
