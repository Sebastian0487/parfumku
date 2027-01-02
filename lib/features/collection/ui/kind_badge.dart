import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../domain/collection_models.dart';

/// Lencana kecil untuk dekan/sampel; botol penuh tidak diberi lencana.
class KindBadge extends StatelessWidget {
  const KindBadge(this.kind, {super.key});

  final BottleKind kind;

  @override
  Widget build(BuildContext context) {
    if (kind == BottleKind.full) return const SizedBox.shrink();
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: c.surfaceTint,
        borderRadius: BorderRadius.circular(AppTokens.radiusPill),
      ),
      child: Text(
        kind.label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: c.brandText,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
