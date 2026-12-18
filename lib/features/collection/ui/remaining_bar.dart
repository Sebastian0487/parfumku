import 'package:flutter/material.dart';

import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../domain/collection_models.dart';

class RemainingBar extends StatelessWidget {
  const RemainingBar(this.bottle, {super.key});

  final BottleSnapshot bottle;

  @override
  Widget build(BuildContext context) {
    final fraction = bottle.remainingFraction.clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sisa ${formatMl(bottle.remainingMl)} dari ${formatMl(bottle.sizeMl)}'
          ' (${formatPercent(fraction)})',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: AppTokens.spacingXs),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppTokens.radiusPill),
          child: LinearProgressIndicator(value: fraction, minHeight: 10),
        ),
      ],
    );
  }
}
