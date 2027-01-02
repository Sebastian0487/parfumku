import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/format/formatters.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glow_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../collection/domain/collection_models.dart';
import '../domain/finance_summary.dart';
import 'finance_providers.dart';

/// Dekan dan sampel dihitung sendiri, tidak masuk total botol penuh.
class SmallBottlesSection extends ConsumerWidget {
  const SmallBottlesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final all =
        ref.watch(bottleSnapshotsProvider).value ?? const <BottleSnapshot>[];
    final small = [
      for (final b in all)
        if (b.isSmall) b,
    ];
    if (small.isEmpty) return const SizedBox.shrink();
    final s = summarizeSmall(
      small.length,
      small.fold(0.0, (t, b) => t + b.sizeMl),
      ref.watch(smallPurchasesProvider).value ?? const [],
    );
    final text = Theme.of(context).textTheme;
    final muted = text.bodyMedium?.copyWith(color: context.colors.inkMuted);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader('Sampel & dekan'),
        GlowCard(
          padding: const EdgeInsets.all(AppTokens.spacing12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${s.count} item · ${formatMl(s.totalMl)} total',
                style: text.titleSmall,
              ),
              const SizedBox(height: AppTokens.spacingXs),
              Text(
                s.totalSpent == 0
                    ? 'Belum ada harga tercatat. Tidak masuk total belanja dan '
                          'biaya per pakai.'
                    : 'Belanja ${formatRupiah(s.totalSpent)}'
                          '${s.pricePerMl == null ? '' : ' · ${formatRupiah(s.pricePerMl!.round())}/ml'}'
                          '. Tidak masuk total belanja dan biaya per pakai.',
                style: muted,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
