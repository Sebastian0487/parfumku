import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../settings/data/settings_repository.dart';
import '../domain/accord_balance.dart';
import '../domain/idle_bottles.dart';
import '../domain/scent_dna.dart';
import '../../recommendation/domain/scent_profile.dart';
import '../../recommendation/ui/recommendation_providers.dart';

final idleMonthsProvider = StreamProvider<int>(
  (ref) => ref.watch(settingsRepositoryProvider).watchIdleMonths(),
);

final surplusProvider = Provider<List<AccordSurplus>>(
  (ref) =>
      findSurplusAccords(ref.watch(bottleSnapshotsProvider).value ?? const []),
);

final accordSharesProvider = Provider<Map<String, double>>(
  (ref) => accordShares(ref.watch(bottleSnapshotsProvider).value ?? const []),
);

final idleBottlesProvider = Provider<List<IdleBottle>>(
  (ref) => findIdleBottles(
    ref.watch(bottleSnapshotsProvider).value ?? const [],
    now: DateTime.now(),
    idleMonths: ref.watch(idleMonthsProvider).value ?? kDefaultIdleMonths,
  ),
);

final scentDnaProvider = Provider<ScentDna?>((ref) {
  final usage = ref.watch(recentUsageProvider).value ?? const [];
  final profile = buildScentProfile(
    bottles: ref.watch(bottleSnapshotsProvider).value ?? const [],
    recentUsage: usage,
  );
  return buildScentDna(profile, usage);
});
