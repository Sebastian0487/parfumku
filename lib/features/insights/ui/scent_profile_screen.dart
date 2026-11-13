import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_header.dart';
import 'balance_card.dart';
import 'insights_providers.dart';

class ScentProfileScreen extends ConsumerWidget {
  const ScentProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shares = ref.watch(accordSharesProvider);
    final surplus = ref.watch(surplusProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Aroma')),
      body: shares.isEmpty
          ? const EmptyState(
              message: 'Tambah parfum dengan notes untuk melihat profil aroma.',
            )
          : ListView(
              padding: const EdgeInsets.all(AppTokens.spacingMd),
              children: [
                for (final s in surplus) ...[
                  BalanceCard(surplus: s),
                  const SizedBox(height: AppTokens.spacingSm),
                ],
                const SectionHeader('Aroma utama koleksi aktif'),
                for (final e in shares.entries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppTokens.spacingSm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${e.key} · ${formatPercent(e.value)}'),
                        const SizedBox(height: AppTokens.spacingXs),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(
                            AppTokens.radiusSm,
                          ),
                          child: LinearProgressIndicator(
                            value: e.value,
                            minHeight: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }
}
