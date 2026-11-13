import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../collection/domain/collection_models.dart';
import '../domain/occasion.dart';
import 'today_providers.dart';

class OccasionEditor extends ConsumerWidget {
  const OccasionEditor({super.key, required this.bottle});

  final BottleSnapshot bottle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final choices = ref.watch(userOccasionsProvider).value ?? const {};
    final isAuto = !choices.containsKey(bottle.perfumeId);
    final effective = effectiveOccasions(bottle, choices);
    final repo = ref.read(occasionRepositoryProvider);
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppTokens.spacingSm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text('Cocok untuk', style: text.titleSmall),
            if (isAuto) Text('otomatis', style: text.labelSmall),
          ],
        ),
        const SizedBox(height: AppTokens.spacingXs),
        Wrap(
          spacing: AppTokens.spacingSm,
          children: [
            for (final o in Occasion.values)
              FilterChip(
                label: Text(o.label),
                selected: effective.contains(o),
                onSelected: (on) => repo.setOccasions(
                  bottle.perfumeId,
                  on ? {...effective, o} : ({...effective}..remove(o)),
                ),
              ),
          ],
        ),
        if (!isAuto)
          TextButton(
            onPressed: () => repo.setOccasions(bottle.perfumeId, const {}),
            child: const Text('Kembalikan otomatis'),
          ),
      ],
    );
  }
}
