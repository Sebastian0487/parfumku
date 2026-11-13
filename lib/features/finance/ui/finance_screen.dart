import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_header.dart';
import '../domain/finance_summary.dart';
import 'finance_providers.dart';

enum _Period { month, year, all }

class FinanceScreen extends ConsumerStatefulWidget {
  const FinanceScreen({super.key});

  @override
  ConsumerState<FinanceScreen> createState() => _FinanceScreenState();
}

class _FinanceScreenState extends ConsumerState<FinanceScreen> {
  _Period _period = _Period.month;

  @override
  Widget build(BuildContext context) {
    final purchases =
        ref.watch(purchasesProvider).value ?? const <PurchaseRecord>[];
    final sales = ref.watch(salesProvider).value ?? const <SaleRecord>[];
    final now = DateTime.now();
    final summary = summarize(
      purchases,
      sales,
      year: _period == _Period.all ? null : now.year,
      month: _period == _Period.month ? now.month : null,
    );
    bool inPeriod(DateTime d) => switch (_period) {
      _Period.month => d.year == now.year && d.month == now.month,
      _Period.year => d.year == now.year,
      _Period.all => true,
    };
    final entries = [
      for (final p in purchases.where((p) => inPeriod(p.date)))
        _Entry.purchase(p),
      for (final s in sales.where((s) => inPeriod(s.date))) _Entry.sale(s),
    ]..sort((a, b) => b.date.compareTo(a.date));

    return Scaffold(
      appBar: AppBar(title: const Text('Keuangan')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spacingMd),
        children: [
          SegmentedButton<_Period>(
            segments: const [
              ButtonSegment(value: _Period.month, label: Text('Bulan ini')),
              ButtonSegment(value: _Period.year, label: Text('Tahun ini')),
              ButtonSegment(value: _Period.all, label: Text('Semua')),
            ],
            selected: {_period},
            onSelectionChanged: (s) => setState(() => _period = s.first),
          ),
          const SizedBox(height: AppTokens.spacingMd),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _row(
                  context,
                  'Total belanja',
                  formatRupiah(summary.totalSpent),
                ),
                _row(
                  context,
                  'Total penjualan',
                  formatRupiah(summary.totalSold),
                ),
                const Divider(),
                _row(
                  context,
                  'Pengeluaran bersih',
                  formatRupiah(summary.net),
                  bold: true,
                ),
              ],
            ),
          ),
          const SectionHeader('Transaksi'),
          if (entries.isEmpty)
            const EmptyState(message: 'Belum ada transaksi di periode ini.'),
          for (final e in entries)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                e.isSale ? Icons.sell_outlined : Icons.shopping_bag_outlined,
              ),
              title: Text(e.label),
              subtitle: Text('${formatDate(e.date)} · ${e.detail}'),
              trailing: Text(
                '${e.isSale ? '+' : '−'}${formatRupiah(e.amount)}',
              ),
            ),
        ],
      ),
    );
  }

  Widget _row(
    BuildContext context,
    String label,
    String value, {
    bool bold = false,
  }) {
    final style = bold
        ? Theme.of(context).textTheme.titleMedium
        : Theme.of(context).textTheme.bodyLarge;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppTokens.spacingXs),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}

class _Entry {
  _Entry.purchase(PurchaseRecord p)
    : label = p.label,
      date = p.date,
      amount = p.price,
      isSale = false,
      detail = pricePerMl(p.price, p.sizeMl) == null
          ? formatMl(p.sizeMl)
          : '${formatMl(p.sizeMl)} · ${formatRupiah(pricePerMl(p.price, p.sizeMl)!.round())}/ml';

  _Entry.sale(SaleRecord s)
    : label = s.label,
      date = s.date,
      amount = s.price,
      isSale = true,
      detail = 'Dijual, sisa ${formatMl(s.remainingMlAtSale)}';

  final String label;
  final DateTime date;
  final int amount;
  final bool isSale;
  final String detail;
}
