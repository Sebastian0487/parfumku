import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../settings/data/settings_repository.dart';
import '../domain/accord_balance.dart';
import '../domain/idle_bottles.dart';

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
