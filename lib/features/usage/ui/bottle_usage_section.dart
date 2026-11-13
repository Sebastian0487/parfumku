import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_tokens.dart';
import '../../collection/domain/collection_models.dart';
import 'calibrate_dialog.dart';
import 'depletion_label.dart';
import 'spray_sheet.dart';
import 'usage_history.dart';
import 'usage_providers.dart';

class BottleUsageSection extends ConsumerWidget {
  const BottleUsageSection({
    super.key,
    required this.bottle,
    this.extraActions = const [],
  });

  final BottleSnapshot bottle;
  final List<Widget> extraActions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (bottle.isActive)
          DepletionLabel(ref.watch(depletionProvider(bottle.bottleId))),
        const SizedBox(height: AppTokens.spacingSm),
        Wrap(
          spacing: AppTokens.spacingSm,
          runSpacing: AppTokens.spacingSm,
          children: [
            if (bottle.isActive)
              FilledButton.icon(
                onPressed: () => showSprayCounterSheet(context, bottle),
                icon: const Icon(Icons.water_drop_outlined),
                label: const Text('Semprot'),
              ),
            OutlinedButton(
              onPressed: () => showUsageHistory(context, bottle.bottleId),
              child: const Text('Riwayat'),
            ),
            if (bottle.isActive)
              OutlinedButton(
                onPressed: () => showCalibrateDialog(context, ref, bottle),
                child: const Text('Kalibrasi'),
              ),
            ...extraActions,
          ],
        ),
      ],
    );
  }
}
