import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../profile/ui/profile_providers.dart';
import '../../usage/ui/spray_sheet.dart';

Future<void> sprayHeroOnce(BuildContext context, WidgetRef ref) async {
  final entry = ref.read(currentHeroEntryProvider);
  if (entry == null) return;
  final bottleId = entry.bottle.bottleId;
  final messenger = ScaffoldMessenger.of(context);
  await ref.read(usageRepositoryProvider).logSprays(bottleId, 1);
  final latest =
      (await ref.read(collectionRepositoryProvider).watchUsage(bottleId).first)
          .firstOrNull;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text('1 semprot tercatat · ${entry.bottle.perfumeName}'),
        duration: const Duration(seconds: 4),
        action: latest == null
            ? null
            : SnackBarAction(
                label: 'Batalkan',
                onPressed: () =>
                    ref.read(usageRepositoryProvider).deleteLog(latest.id),
              ),
      ),
    );
}

Future<void> openHeroSpraySheet(BuildContext context, WidgetRef ref) async {
  final entry = ref.read(currentHeroEntryProvider);
  if (entry == null) return;
  await showSprayCounterSheet(context, entry.bottle);
}
