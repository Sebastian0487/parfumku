import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/format/formatters.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../collection/domain/collection_models.dart';
import '../../collection/ui/add_bottle_sheet.dart';
import '../../collection/ui/catalog_traits.dart';
import '../domain/try_item.dart';

/// Teks perbandingan harga per ml sampel dan botol penuh; null bila datanya
/// tidak cukup untuk membandingkan.
String? priceComparison({
  required double sampleSizeMl,
  required int? samplePrice,
  required int? fullPrice,
  required double? fullSizeMl,
}) {
  final full = (fullPrice != null && fullSizeMl != null && fullSizeMl > 0)
      ? fullPrice / fullSizeMl
      : null;
  if (full == null) return null;
  final fullText =
      'Botol penuh ${formatRupiah(fullPrice!)} / ${formatMl(fullSizeMl!)}'
      ' (≈ ${formatRupiah(full.round())}/ml)';
  if (samplePrice == null || sampleSizeMl <= 0) return fullText;
  final sample = samplePrice / sampleSizeMl;
  return 'Sampel ≈ ${formatRupiah(sample.round())}/ml · $fullText';
}

/// Kartu "suka atau beli botol penuh" untuk sampel/dekan yang hampir habis.
class SampleDecisionCard extends ConsumerWidget {
  const SampleDecisionCard({super.key, required this.bottle});

  final BottleSnapshot bottle;

  String get _title {
    final kind = bottle.kind.label;
    return bottle.status == BottleStatus.empty || bottle.remainingMl <= 0
        ? '$kind ${bottle.perfumeName} sudah habis'
        : '$kind ${bottle.perfumeName} tinggal '
              '${(bottle.remainingFraction * 100).round()}%';
  }

  Future<void> _decide(WidgetRef ref, TryVerdict verdict) =>
      ref.read(tryRepositoryProvider).decide(bottle.catalogId!, verdict);

  Future<void> _buy(BuildContext context, WidgetRef ref) {
    final repo = ref.read(tryRepositoryProvider);
    final catalogId = bottle.catalogId!;
    return showAddBottleSheet(
      context,
      ref,
      bottle.perfumeId,
      onAdded: () async {
        await repo.decide(catalogId, TryVerdict.like);
        await repo.markBoughtByCatalog(catalogId);
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final c = context.colors;
    final catalog = ref.watch(catalogPerfumeProvider(bottle.catalogId!)).value;
    final comparison = priceComparison(
      sampleSizeMl: bottle.sizeMl,
      samplePrice: bottle.purchasePrice,
      fullPrice: catalog?.priceIdr,
      fullSizeMl: catalog?.sizeMl,
    );
    return Container(
      key: Key('sampleDecision-${bottle.bottleId}'),
      padding: const EdgeInsets.all(AppTokens.spacing12),
      decoration: BoxDecoration(
        color: c.surface,
        border: Border.all(color: c.line),
        borderRadius: BorderRadius.circular(AppTokens.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_title, style: text.titleSmall),
          const SizedBox(height: AppTokens.spacingXs),
          Text(
            'Bagaimana menurut Anda? Putusan disimpan di daftar Coba.',
            style: text.bodySmall?.copyWith(color: c.inkMuted),
          ),
          if (comparison != null) ...[
            const SizedBox(height: AppTokens.spacingXs),
            Text(comparison, style: text.bodySmall),
          ],
          const SizedBox(height: AppTokens.spacingSm),
          Wrap(
            spacing: AppTokens.spacingSm,
            runSpacing: AppTokens.spacingSm,
            children: [
              for (final v in TryVerdict.values)
                ActionChip(
                  avatar: Icon(v.icon, size: 18),
                  label: Text(v.label),
                  onPressed: () => _decide(ref, v),
                ),
              FilledButton.icon(
                key: const Key('buyFullButton'),
                onPressed: () => _buy(context, ref),
                icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                label: const Text('Beli botol penuh'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
