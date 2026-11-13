import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../domain/occasion.dart';
import '../domain/today_picker.dart';

final userOccasionsProvider = StreamProvider<Map<int, Set<Occasion>>>(
  (ref) => ref.watch(occasionRepositoryProvider).watchAll(),
);

final todayProvider = Provider.family<TodayResult, Occasion?>(
  (ref, occasion) => pickForToday(
    bottles: ref.watch(bottleSnapshotsProvider).value ?? const [],
    userChoices: ref.watch(userOccasionsProvider).value ?? const {},
    occasion: occasion,
    now: DateTime.now(),
  ),
);
