import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../data/finance_repository.dart';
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
