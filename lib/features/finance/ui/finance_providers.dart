import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../collection/domain/collection_models.dart';
import '../../usage/domain/usage_entry.dart';
import '../data/finance_repository.dart';
import '../domain/cost_per_use.dart';
import '../domain/finance_summary.dart';

final financeRepositoryProvider = Provider<FinanceRepository>(
  (ref) => FinanceRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(collectionRepositoryProvider),
  ),
);

final purchasesProvider = StreamProvider<List<PurchaseRecord>>(
  (ref) => ref.watch(financeRepositoryProvider).watchPurchases(),
);

final smallPurchasesProvider = StreamProvider<List<PurchaseRecord>>(
  (ref) => ref.watch(financeRepositoryProvider).watchSmallPurchases(),
);

final salesProvider = StreamProvider<List<SaleRecord>>(
  (ref) => ref.watch(financeRepositoryProvider).watchSales(),
);

final monthSpendingProvider = Provider<FinanceSummary>((ref) {
  final now = DateTime.now();
  return summarize(
    ref.watch(purchasesProvider).value ?? const [],
    ref.watch(salesProvider).value ?? const [],
    year: now.year,
    month: now.month,
  );
});

final allUsageProvider = StreamProvider<List<UsageEntryWithBottle>>(
  (ref) => ref
      .watch(collectionRepositoryProvider)
      .watchUsageSince(DateTime.fromMillisecondsSinceEpoch(0)),
);

final costPerUseProvider = Provider<List<CostPerUse>>(
  (ref) => costPerUse(
    ref.watch(bottleSnapshotsProvider).value ?? const <BottleSnapshot>[],
    ref.watch(allUsageProvider).value ?? const [],
  ),
);
