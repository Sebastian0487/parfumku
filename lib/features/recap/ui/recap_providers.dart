import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../finance/ui/finance_providers.dart';
import '../../try_list/ui/try_providers.dart';
import '../domain/recap.dart';

final recapProvider = FutureProvider.autoDispose.family<Recap, RecapPeriod>((
  ref,
  period,
) async {
  final bottles = await ref.watch(bottleSnapshotsProvider.future);
  final usage = await ref
      .watch(collectionRepositoryProvider)
      .watchUsageSince(period.start)
      .first;
  return buildRecap(
    period: period,
    bottles: bottles,
    usage: usage,
    purchases: await ref.watch(purchasesProvider.future),
    sales: await ref.watch(salesProvider.future),
    tries: await ref.watch(tryItemsProvider.future),
    now: DateTime.now(),
  );
});
