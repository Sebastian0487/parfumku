import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../collection/domain/collection_models.dart';
import '../domain/usage_math.dart';
import 'spray_counter.dart';

Future<void> showSprayCounterSheet(
  BuildContext context,
  BottleSnapshot bottle,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _SpraySheet(bottle: bottle),
  );
}

class _SpraySheet extends ConsumerWidget {
  const _SpraySheet({required this.bottle});

  final BottleSnapshot bottle;

  Future<void> _save(
    BuildContext context,
    WidgetRef ref,
    int sprays,
    DateTime at,
  ) async {
    await ref
        .read(usageRepositoryProvider)
        .logSprays(bottle.bottleId, sprays, at: at);
    final emptied =
        bottle.remainingMl - spraysToMl(sprays, bottle.mlPerSpray) <= 0;
    if (!context.mounted) return;
    Navigator.of(context).pop();
    if (!emptied) return;
    final markEmpty = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Botol habis?'),
        content: Text('${bottle.label} sudah mencapai 0 ml.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Belum'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Tandai habis'),
          ),
        ],
      ),
    );
    if (markEmpty == true) {
      await ref
          .read(collectionRepositoryProvider)
          .setStatus(bottle.bottleId, BottleStatus.empty);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.spacingLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(bottle.label, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppTokens.spacingMd),
            SprayCounter(
              mlPerSpray: bottle.mlPerSpray,
              earliest: bottle.startedAt,
              onSave: (sprays, at) => _save(context, ref, sprays, at),
            ),
          ],
        ),
      ),
    );
  }
}
