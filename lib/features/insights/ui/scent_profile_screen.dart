import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/share_image.dart';
import 'balance_card.dart';
import 'dna_card.dart';
import 'insights_providers.dart';

class ScentProfileScreen extends ConsumerStatefulWidget {
  const ScentProfileScreen({super.key});

  @override
  ConsumerState<ScentProfileScreen> createState() => _ScentProfileScreenState();
}

class _ScentProfileScreenState extends ConsumerState<ScentProfileScreen> {
  final _cardKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final dna = ref.watch(scentDnaProvider);
    final surplus = ref.watch(surplusProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('DNA Aroma'),
        actions: [
          if (dna != null)
            IconButton(
              tooltip: 'Bagikan',
              icon: const Icon(Icons.share_outlined),
              onPressed: () => shareWidgetImage(
                _cardKey,
                fileName: 'dna-aroma.png',
                text: 'DNA Aroma-ku dari Parfumku',
              ),
            ),
        ],
      ),
      body: dna == null
          ? const EmptyState(
              message: 'Tambah parfum untuk melihat DNA Aroma-mu',
            )
          : ListView(
              padding: const EdgeInsets.all(AppTokens.gutter),
              children: [
                RepaintBoundary(
                  key: _cardKey,
                  child: DnaCard(dna: dna),
                ),
                if (surplus.isNotEmpty) ...[
                  const SectionHeader('Keseimbangan koleksi'),
                  for (final s in surplus) ...[
                    BalanceCard(surplus: s),
                    const SizedBox(height: AppTokens.spacing12),
                  ],
                ],
              ],
            ),
    );
  }
}
