import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../finance/ui/sell_bottle_sheet.dart';
import '../../usage/ui/spray_sheet.dart';
import '../domain/idle_bottles.dart';

String describeIdle(IdleBottle idle) =>
    '${idle.bottle.perfumeName} belum dipakai ${idle.monthsIdle} bulan, '
    'sisa ${formatMl(idle.bottle.remainingMl)}. Pakai atau jual?';

class IdleBottleCard extends ConsumerWidget {
  const IdleBottleCard({super.key, required this.idle});

  final IdleBottle idle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.inventory_outlined),
              const SizedBox(width: AppTokens.spacingSm),
              Expanded(child: Text(describeIdle(idle))),
            ],
          ),
          const SizedBox(height: AppTokens.spacingSm),
          Wrap(
            spacing: AppTokens.spacingSm,
            children: [
              FilledButton.tonal(
                onPressed: () => showSprayCounterSheet(context, idle.bottle),
                child: const Text('Semprot'),
              ),
              OutlinedButton(
                onPressed: () => showSellBottleSheet(context, idle.bottle),
                child: const Text('Jual'),
              ),
              TextButton(
                onPressed: () => ref
                    .read(collectionRepositoryProvider)
                    .ignoreUntil(
                      idle.bottle.bottleId,
                      ignoreUntilFrom(DateTime.now()),
                    ),
                child: const Text('Abaikan'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
