import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/catalog/catalog_perfume.dart';
import '../../../core/catalog/search_key.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glow_card.dart';
import '../domain/collection_models.dart';

final catalogPerfumeProvider = FutureProvider.family<CatalogPerfume?, int>(
  (ref, id) async =>
      (await ref.watch(catalogRepositoryProvider.future)).getById(id),
);

const _longevityLabels = [
  'Sangat singkat',
  'Singkat',
  'Sedang',
  'Tahan lama',
  'Sangat tahan lama',
];
const _sillageLabels = ['Dekat kulit', 'Sedang', 'Kuat', 'Sangat kuat'];

/// Daya tahan dan sillage dari suara pengguna Fragrantica (data katalog).
/// Tidak tampil untuk parfum manual atau yang suaranya belum cukup.
class CatalogTraits extends ConsumerWidget {
  const CatalogTraits({super.key, required this.bottle});

  final BottleSnapshot bottle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = bottle.catalogId;
    if (id == null) return const SizedBox.shrink();
    return ref
        .watch(catalogPerfumeProvider(id))
        .maybeWhen(
          data: (c) {
            // Nomor katalog bisa bergeser bila katalog dibangun ulang, jadi
            // pastikan yang terbaca memang parfum ini.
            if (c == null ||
                foldForSearch('${c.name} ${c.brand}') !=
                    foldForSearch('${bottle.perfumeName} ${bottle.brand}') ||
                (c.longevity == null && c.sillage == null)) {
              return const SizedBox.shrink();
            }
            return _TraitsCard(longevity: c.longevity, sillage: c.sillage);
          },
          orElse: () => const SizedBox.shrink(),
        );
  }
}

class _TraitsCard extends StatelessWidget {
  const _TraitsCard({this.longevity, this.sillage});

  final double? longevity;
  final double? sillage;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: AppTokens.spacingMd),
      child: GlowCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kata pengguna Fragrantica', style: text.titleSmall),
            const SizedBox(height: AppTokens.spacing12),
            if (longevity != null)
              _TraitRow(
                label: 'Daya tahan',
                value: longevity!,
                max: 5,
                words: _longevityLabels,
              ),
            if (longevity != null && sillage != null)
              const SizedBox(height: AppTokens.spacing12),
            if (sillage != null)
              _TraitRow(
                label: 'Sillage',
                value: sillage!,
                max: 4,
                words: _sillageLabels,
              ),
          ],
        ),
      ),
    );
  }
}

class _TraitRow extends StatelessWidget {
  const _TraitRow({
    required this.label,
    required this.value,
    required this.max,
    required this.words,
  });

  final String label;
  final double value;
  final int max;
  final List<String> words;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final word = words[value.round().clamp(1, max) - 1];
    final shown = value.toStringAsFixed(1).replaceAll('.', ',');
    return Semantics(
      label: '$label $word, $shown dari $max',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: text.bodyMedium)),
              Text('$word · $shown/$max', style: text.bodySmall),
            ],
          ),
          const SizedBox(height: AppTokens.spacingXs),
          LinearProgressIndicator(
            value: value / max,
            minHeight: 8,
            color: AppTokens.brand,
            backgroundColor: context.colors.surfaceTint,
          ),
        ],
      ),
    );
  }
}
