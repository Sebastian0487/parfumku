import 'dart:isolate';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/catalog/catalog_perfume.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/domain/scent.dart';
import '../../usage/domain/usage_entry.dart';
import '../domain/recommender.dart';
import '../domain/scent_profile.dart';

typedef RecommendationFilter = ({String? gender, BrandGroup? group});

typedef RecommendationResult = ({
  List<Recommendation> similar,
  List<Recommendation> fresh,
});

final favoriteGroupsProvider = StreamProvider<Set<BrandGroup>>(
  (ref) => ref.watch(settingsRepositoryProvider).watchFavoriteGroups(),
);

final recentUsageProvider = StreamProvider<List<UsageEntryWithBottle>>(
  (ref) => ref
      .watch(collectionRepositoryProvider)
      .watchUsageSince(DateTime.now().subtract(const Duration(days: 30))),
);

final recommendationCandidatesProvider = FutureProvider<List<CatalogPerfume>>(
  (ref) async => (await ref.watch(
    catalogRepositoryProvider.future,
  )).loadRecommendationCandidates(),
);

final recommendationsProvider = FutureProvider.autoDispose
    .family<RecommendationResult, RecommendationFilter>((ref, filter) async {
      final bottles = await ref.watch(bottleSnapshotsProvider.future);
      final usage = await ref.watch(recentUsageProvider.future);
      final favorites = await ref.watch(favoriteGroupsProvider.future);
      final candidates = await ref.watch(
        recommendationCandidatesProvider.future,
      );
      final weekAgo = DateTime.now().subtract(const Duration(days: 7));

      return Isolate.run(() {
        final profile = buildScentProfile(bottles: bottles, recentUsage: usage);
        return (
          similar: recommendSimilar(
            profile: profile,
            candidates: candidates,
            owned: bottles,
            last7Days: [
              for (final u in usage)
                if (u.entry.usedAt.isAfter(weekAgo)) u,
            ],
            favorites: favorites,
            gender: filter.gender,
            groupFilter: filter.group,
          ),
          fresh: recommendNew(
            profile: profile,
            candidates: candidates,
            owned: bottles,
            favorites: favorites,
            rareAccords: rareAccords(profile),
            gender: filter.gender,
            groupFilter: filter.group,
          ),
        );
      });
    });
