import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../domain/depletion.dart';
import '../domain/usage_entry.dart';

final bottleUsageProvider = StreamProvider.family<List<UsageEntry>, int>(
  (ref, bottleId) =>
      ref.watch(collectionRepositoryProvider).watchUsage(bottleId),
);

final depletionProvider = Provider.family<DepletionEstimate?, int>((
  ref,
  bottleId,
) {
  final bottles = ref.watch(bottleSnapshotsProvider).value ?? const [];
  final logs = ref.watch(bottleUsageProvider(bottleId)).value ?? const [];
  final bottle = bottles.where((b) => b.bottleId == bottleId).firstOrNull;
  if (bottle == null) return null;
  return estimateDepletion(
    remainingMl: bottle.remainingMl,
    logs: logs,
    now: DateTime.now(),
  );
});
