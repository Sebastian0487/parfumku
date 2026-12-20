import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/domain/scent.dart';
import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glow_button.dart';
import '../../../core/widgets/glow_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../bottle/ui/bottle_share_sheet.dart';
import '../../finance/ui/sell_bottle_sheet.dart';
import '../../today/ui/occasion_editor.dart';
import '../../usage/ui/bottle_usage_section.dart';
import '../domain/collection_models.dart';
import 'bottle_form.dart';
import 'catalog_traits.dart';
import 'perfume_badge.dart';
import 'remaining_bar.dart';

class PerfumeDetailScreen extends ConsumerWidget {
  const PerfumeDetailScreen({super.key, required this.perfumeId});

  final int perfumeId;

  Future<void> _addBottle(BuildContext context, WidgetRef ref) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          left: AppTokens.gutter,
          right: AppTokens.gutter,
          top: AppTokens.spacingSm,
          bottom:
              MediaQuery.of(sheetContext).viewInsets.bottom + AppTokens.gutter,
        ),
        child: SingleChildScrollView(
          child: BottleForm(
            submitLabel: 'Tambah botol',
            onSubmit: (data) async {
              await ref
                  .read(collectionRepositoryProvider)
                  .addBottle(
                    perfumeId: perfumeId,
                    sizeMl: data.sizeMl,
                    initialMl: data.initialMl,
                    mlPerSpray: data.mlPerSpray,
                    startedAt: data.startedAt,
                    purchasePrice: data.purchasePrice,
                    purchaseDate: data.purchaseDate,
                    store: data.store,
                  );
              if (sheetContext.mounted) Navigator.of(sheetContext).pop();
            },
          ),
        ),
      ),
    );
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Hapus parfum?'),
        content: const Text(
          'Semua botol, riwayat pemakaian, dan transaksinya ikut terhapus.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppTokens.danger),
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(collectionRepositoryProvider).deletePerfume(perfumeId);
    if (context.mounted) Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final snapshots = ref.watch(bottleSnapshotsProvider);
    return snapshots.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: EmptyState(message: 'Gagal memuat: $e')),
      data: (all) {
        final bottles = all.where((b) => b.perfumeId == perfumeId).toList();
        if (bottles.isEmpty) {
          return Scaffold(
            appBar: AppBar(),
            body: const EmptyState(message: 'Parfum tidak ditemukan'),
          );
        }
        final p = bottles.first;
        final text = Theme.of(context).textTheme;
        return Scaffold(
          appBar: AppBar(
            title: Text(p.perfumeName),
            actions: [
              IconButton(
                tooltip: 'Bandingkan dengan…',
                icon: const Icon(Icons.compare_arrows),
                onPressed: () => context.push('/bandingkan?a=$perfumeId'),
              ),
              IconButton(
                tooltip: 'Bagikan kartu botol',
                icon: const Icon(Icons.share_outlined),
                onPressed: () => showBottleShareSheet(
                  context,
                  ref,
                  bottles.firstWhere((b) => b.isActive, orElse: () => p),
                ),
              ),
              IconButton(
                tooltip: 'Hapus parfum',
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _delete(context, ref),
              ),
            ],
          ),
          floatingActionButton: GlowButton(
            variant: GlowButtonVariant.tangerine,
            onPressed: () => _addBottle(context, ref),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add),
                SizedBox(width: AppTokens.spacingSm),
                Text('Tambah botol'),
              ],
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppTokens.gutter,
              AppTokens.spacingSm,
              AppTokens.gutter,
              AppTokens.spacingMd,
            ),
            children: [
              Row(
                children: [
                  PerfumeBadge(color: perfumeColor(p.mainAccord)),
                  const SizedBox(width: AppTokens.spacing12),
                  Expanded(
                    child: Text(
                      '${p.brand} · ${p.brandGroup.label}',
                      style: text.titleMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spacingSm),
              if (p.accords.isEmpty)
                const Text(
                  'Notes belum diisi, parfum ini belum ikut analisis aroma.',
                )
              else
                Wrap(
                  spacing: AppTokens.spacingSm,
                  runSpacing: AppTokens.spacingSm,
                  children: [
                    for (final a in p.accords) Chip(label: Text(a.accord)),
                  ],
                ),
              for (final layer in NoteLayer.values)
                if ((p.notes[layer] ?? const []).isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: AppTokens.spacingSm),
                    child: Text(
                      '${_layerLabel(layer)}: ${p.notes[layer]!.join(', ')}',
                    ),
                  ),
              CatalogTraits(bottle: p),
              const SizedBox(height: AppTokens.spacingMd),
              OccasionEditor(bottle: p),
              const SectionHeader('Botol'),
              for (final b in bottles) ...[
                BottleCard(
                  bottle: b,
                  footer: BottleUsageSection(
                    bottle: b,
                    extraActions: [
                      if (b.isActive)
                        OutlinedButton.icon(
                          onPressed: () => showSellBottleSheet(context, b),
                          icon: const Icon(Icons.sell_outlined),
                          label: const Text('Jual'),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.spacing12),
              ],
              const SizedBox(height: 80),
            ],
          ),
        );
      },
    );
  }

  String _layerLabel(NoteLayer layer) => switch (layer) {
    NoteLayer.top => 'Top',
    NoteLayer.middle => 'Middle',
    NoteLayer.base => 'Base',
  };
}

class BottleCard extends StatelessWidget {
  const BottleCard({super.key, required this.bottle, this.footer});

  final BottleSnapshot bottle;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final b = bottle;
    return GlowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Botol ${formatMl(b.sizeMl)}',
                  style: text.titleSmall,
                ),
              ),
              Chip(label: Text(b.status.label)),
            ],
          ),
          if (b.isActive) RemainingBar(b),
          const SizedBox(height: AppTokens.spacingSm),
          Text(
            '${formatMlPerSpray(b.mlPerSpray)} per semprot',
            style: text.bodySmall,
          ),
          if (b.purchasePrice != null)
            Text(
              'Dibeli ${formatRupiah(b.purchasePrice!)}'
              '${b.purchaseDate != null ? ' · ${formatDate(b.purchaseDate!)}' : ''}'
              '${b.store != null ? ' · ${b.store}' : ''}',
              style: text.bodySmall,
            ),
          if (footer != null) ...[
            const SizedBox(height: AppTokens.spacingSm),
            footer!,
          ],
        ],
      ),
    );
  }
}
