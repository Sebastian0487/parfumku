import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/domain/scent.dart';
import '../../compare/domain/compare.dart';
import '../domain/day_part.dart';
import '../domain/occasion.dart';
import '../domain/today_picker.dart';

final userOccasionsProvider = StreamProvider<Map<int, Set<Occasion>>>(
  (ref) => ref.watch(occasionRepositoryProvider).watchAll(),
);

/// Porsi musim katalog per parfum koleksi. Kosong bila tidak ada parfum
/// katalog, sehingga katalog tidak dibuka sama sekali.
final todaySeasonsProvider = FutureProvider<Map<int, Seasons>>((ref) async {
  final bottles = ref.watch(bottleSnapshotsProvider).value ?? const [];
  final withCatalog = [
    for (final b in bottles)
      if (b.isActive && b.catalogId != null) b,
  ];
  if (withCatalog.isEmpty) return const {};
  final repo = await ref.watch(catalogRepositoryProvider.future);
  final catalog = await repo.getByIds([
    for (final b in withCatalog) b.catalogId!,
  ]);
  return {
    for (final b in withCatalog)
      if (catalog[b.catalogId] case final c?
          when catalogMatchesBottle(b, c) && c.seasons != null)
        b.perfumeId: c.seasons!,
  };
});

final todayProvider = Provider.family<TodayResult, Occasion?>((ref, occasion) {
  final now = DateTime.now();
  return pickForToday(
    bottles: ref.watch(bottleSnapshotsProvider).value ?? const [],
    userChoices: ref.watch(userOccasionsProvider).value ?? const {},
    occasion: occasion,
    now: now,
    dayPart: dayPartOf(now),
    seasons: ref.watch(todaySeasonsProvider).value ?? const {},
  );
});
