import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../collection/domain/collection_models.dart';
import '../../recommendation/ui/recommendation_providers.dart';
import '../../usage/ui/usage_providers.dart';
import '../domain/home_logic.dart';

final quickSprayProvider = Provider<List<BottleSnapshot>>(
  (ref) => quickSprayOrder(
    ref.watch(bottleSnapshotsProvider).value ?? const [],
    ref.watch(recentUsageProvider).value ?? const [],
  ),
);

final topUsedThisWeekProvider = Provider<List<BottleSnapshot>>((ref) {
  final weekAgo = DateTime.now().subtract(const Duration(days: 7));
  final usage = ref.watch(recentUsageProvider).value ?? const [];
  return topUsed(ref.watch(bottleSnapshotsProvider).value ?? const [], [
    for (final u in usage)
      if (u.entry.usedAt.isAfter(weekAgo)) u,
  ]);
});

final almostEmptyProvider = Provider<List<BottleSnapshot>>((ref) {
  final bottles = ref.watch(bottleSnapshotsProvider).value ?? const [];
  return almostEmpty(bottles, {
    for (final b in bottles)
      if (b.isActive) b.bottleId: ref.watch(depletionProvider(b.bottleId)),
  });
});
