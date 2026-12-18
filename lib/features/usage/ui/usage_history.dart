import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import 'usage_providers.dart';

Future<void> showUsageHistory(BuildContext context, int bottleId) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      builder: (_, controller) =>
          _UsageHistory(bottleId: bottleId, controller: controller),
    ),
  );
}

class _UsageHistory extends ConsumerWidget {
  const _UsageHistory({required this.bottleId, required this.controller});

  final int bottleId;
  final ScrollController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logs = ref.watch(bottleUsageProvider(bottleId)).value ?? const [];
    return ListView(
      controller: controller,
      padding: const EdgeInsets.all(AppTokens.gutter),
      children: [
        Text(
          'Riwayat pemakaian',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        if (logs.isEmpty)
          const Padding(
            padding: EdgeInsets.all(AppTokens.spacingLg),
            child: Text('Belum ada pemakaian tercatat.'),
          ),
        for (final log in logs)
          ListTile(
            title: Text('${log.sprays} semprot · ${formatMlPerSpray(log.ml)}'),
            subtitle: Text(formatDate(log.usedAt)),
            trailing: IconButton(
              tooltip: 'Hapus',
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (c) => AlertDialog(
                    title: const Text('Hapus catatan ini?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(c, false),
                        child: const Text('Batal'),
                      ),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTokens.danger,
                          shadowColor: AppTokens.danger,
                        ),
                        onPressed: () => Navigator.pop(c, true),
                        child: const Text('Hapus'),
                      ),
                    ],
                  ),
                );
                if (ok == true) {
                  await ref.read(usageRepositoryProvider).deleteLog(log.id);
                }
              },
            ),
          ),
      ],
    );
  }
}
