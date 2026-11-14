import 'package:flutter/material.dart';

import '../../../core/catalog/catalog_perfume.dart';
import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';

const kInferredLabel = 'aroma diperkirakan dari notes';

class PerfumeSummary extends StatelessWidget {
  const PerfumeSummary({super.key, required this.perfume});

  final CatalogPerfume perfume;

  @override
  Widget build(BuildContext context) {
    final p = perfume;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(p.name, style: text.titleMedium),
        Text('${p.brand} · ${p.brandGroup.label}', style: text.bodySmall),
        if (formatPriceSize(p.priceIdr, p.sizeMl) case final price?)
          Text(price, style: text.labelLarge),
        const SizedBox(height: AppTokens.spacingSm),
        Wrap(
          spacing: AppTokens.spacingSm,
          children: [
            for (final a in p.accordNames.take(3))
              Chip(label: Text(a), visualDensity: VisualDensity.compact),
          ],
        ),
        if (p.accordsInferred)
          Text(
            kInferredLabel,
            style: text.labelSmall?.copyWith(fontStyle: FontStyle.italic),
          ),
      ],
    );
  }
}
