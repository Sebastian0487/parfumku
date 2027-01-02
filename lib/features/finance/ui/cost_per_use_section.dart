import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/formatters.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glow_card.dart';
import '../../../core/widgets/section_header.dart';
import '../domain/cost_per_use.dart';
import 'finance_providers.dart';

const _collapsedCount = 5;

class CostPerUseSection extends ConsumerStatefulWidget {
  const CostPerUseSection({super.key});

  @override
  ConsumerState<CostPerUseSection> createState() => _CostPerUseSectionState();
}

class _CostPerUseSectionState extends ConsumerState<CostPerUseSection> {
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final rows = ref.watch(costPerUseProvider);
    final shown = _all ? rows : rows.take(_collapsedCount).toList();
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader('Biaya per pakai'),
        if (rows.isEmpty)
          Text(
            'Isi harga beli di botol untuk melihat biaya per pakai.',
            style: text.bodyMedium?.copyWith(color: context.colors.inkMuted),
          )
        else ...[
          for (final r in shown) ...[
            _CostTile(row: r),
            const SizedBox(height: AppTokens.spacingSm),
          ],
          if (rows.length > _collapsedCount)
            TextButton(
              onPressed: () => setState(() => _all = !_all),
              child: Text(_all ? 'Ringkas' : 'Lihat semua (${rows.length})'),
            ),
          Text(
            'Satu pakai = satu hari ada catatan semprot. Dari yang paling '
            'hemat.',
            style: text.bodySmall?.copyWith(color: context.colors.inkMuted),
          ),
        ],
      ],
    );
  }
}

class _CostTile extends StatelessWidget {
  const _CostTile({required this.row});

  final CostPerUse row;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final b = row.bottle;
    final perWear = row.perWear;
    final perSpray = row.perSpray;
    final status = b.isActive ? '' : ' · ${b.status.label}';
    return GlowCard(
      padding: const EdgeInsets.all(AppTokens.spacing12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(b.perfumeName, style: text.titleSmall),
                Text(
                  '${formatRupiah(row.price)} · ${formatMl(b.sizeMl)}$status',
                  style: text.bodySmall?.copyWith(color: context.colors.inkMuted),
                ),
                Text(
                  perWear == null
                      ? 'Belum dipakai'
                      : '${row.wearDays} hari pakai · ${row.sprays} semprot'
                            ' · ${formatRupiah(perSpray!.round())}/semprot',
                  style: text.bodySmall?.copyWith(color: context.colors.inkMuted),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppTokens.spacingSm),
          Text(
            perWear == null ? '—' : '${formatRupiah(perWear.round())}/pakai',
            style: text.titleSmall,
          ),
        ],
      ),
    );
  }
}
