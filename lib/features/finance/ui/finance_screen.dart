import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/formatters.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glow_card.dart';
import '../../../core/widgets/section_header.dart';
import '../domain/finance_summary.dart';
import 'cost_per_use_section.dart';
import 'finance_providers.dart';
import 'small_bottles_section.dart';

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
        padding: const EdgeInsets.all(AppTokens.gutter),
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
          GlowCard(
            tone: GlowTone.brand,
            padding: const EdgeInsets.all(AppTokens.spacing20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pengeluaran bersih',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(color: AppTokens.onBrand),
                ),
                Text(
                  formatRupiah(summary.net),
                  style: Theme.of(
                    context,
                  ).textTheme.displaySmall?.copyWith(color: AppTokens.onBrand),
                ),
                const Divider(color: Color(0x4DFFFFFF)),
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
              ],
            ),
          ),
          const CostPerUseSection(),
          const SmallBottlesSection(),
          const SectionHeader('Transaksi'),
          if (entries.isEmpty)
            const EmptyState(message: 'Belum ada transaksi di periode ini.'),
          for (final e in entries) ...[
            _EntryTile(entry: e),
            const SizedBox(height: AppTokens.spacing12),
          ],
        ],
      ),
    );
  }

  Widget _row(BuildContext context, String label, String value) {
    final style = Theme.of(
      context,
    ).textTheme.bodyLarge?.copyWith(color: AppTokens.onBrand);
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

class _EntryTile extends StatelessWidget {
  const _EntryTile({required this.entry});

  final _Entry entry;

  @override
  Widget build(BuildContext context) {
    final e = entry;
    final text = Theme.of(context).textTheme;
    return GlowCard(
      padding: const EdgeInsets.all(AppTokens.spacing12),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: e.isSale ? AppTokens.gLeaf : AppTokens.gTangerine,
              borderRadius: BorderRadius.circular(AppTokens.radiusMd),
            ),
            child: Icon(
              e.isSale ? Icons.sell_outlined : Icons.shopping_bag_outlined,
              color: e.isSale ? AppTokens.onBrand : AppTokens.ink,
            ),
          ),
          const SizedBox(width: AppTokens.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(e.label, style: text.titleSmall),
                Text(
                  '${formatDate(e.date)} · ${e.detail}',
                  style: text.bodySmall?.copyWith(color: context.colors.inkMuted),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppTokens.spacingSm),
          Text(
            '${e.isSale ? '+' : '−'}${formatRupiah(e.amount)}',
            style: text.titleSmall?.copyWith(
              color: e.isSale ? context.colors.success : context.colors.ink,
            ),
          ),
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
