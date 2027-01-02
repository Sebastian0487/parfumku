import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glow_button.dart';
import '../../../core/widgets/glow_card.dart';
import '../domain/collection_grouping.dart';
import 'kind_badge.dart';
import 'perfume_badge.dart';
import 'remaining_bar.dart';

class CollectionScreen extends ConsumerStatefulWidget {
  const CollectionScreen({super.key});

  @override
  ConsumerState<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends ConsumerState<CollectionScreen> {
  bool _showActive = true;
  bool _smallOnly = false;

  @override
  Widget build(BuildContext context) {
    final snapshots = ref.watch(bottleSnapshotsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Koleksi'),
        actions: [
          IconButton(
            tooltip: 'Bandingkan parfum',
            icon: const Icon(Icons.compare_arrows),
            onPressed: () => context.push('/bandingkan'),
          ),
        ],
      ),
      floatingActionButton: GlowButton(
        variant: GlowButtonVariant.tangerine,
        onPressed: () => context.push('/koleksi/tambah'),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add),
            SizedBox(width: AppTokens.spacingSm),
            Text('Tambah'),
          ],
        ),
      ),
      body: snapshots.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: 'Gagal memuat koleksi: $e'),
        data: (bottles) {
          final groups = groupByPerfume(
            bottles,
            active: _showActive,
            smallOnly: _smallOnly,
          );
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppTokens.gutter,
              AppTokens.spacingSm,
              AppTokens.gutter,
              AppTokens.spacingXl * 2,
            ),
            children: [
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('Aktif')),
                  ButtonSegment(value: false, label: Text('Habis & Terjual')),
                ],
                selected: {_showActive},
                onSelectionChanged: (s) =>
                    setState(() => _showActive = s.first),
              ),
              const SizedBox(height: AppTokens.spacingSm),
              Align(
                alignment: Alignment.centerLeft,
                child: FilterChip(
                  key: const Key('smallOnlyChip'),
                  label: const Text('Sampel & dekan'),
                  selected: _smallOnly,
                  onSelected: (v) => setState(() => _smallOnly = v),
                ),
              ),
              const SizedBox(height: AppTokens.spacingSm),
              if (groups.isEmpty)
                EmptyState(
                  message: _smallOnly
                      ? 'Belum ada sampel atau dekan.'
                      : _showActive
                      ? 'Belum ada parfum. Tambah parfum pertama Anda.'
                      : 'Belum ada botol yang habis atau terjual.',
                ),
              for (final g in groups) ...[
                _PerfumeCard(group: g),
                const SizedBox(height: AppTokens.spacing12),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _PerfumeCard extends StatelessWidget {
  const _PerfumeCard({required this.group});

  final PerfumeGroup group;

  @override
  Widget build(BuildContext context) {
    final first = group.first;
    final text = Theme.of(context).textTheme;
    return GlowCard(
      onTap: () => context.push('/koleksi/${group.perfumeId}'),
      padding: const EdgeInsets.all(AppTokens.spacing12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PerfumeBadge(color: perfumeColor(first.mainAccord)),
          const SizedBox(width: AppTokens.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(first.perfumeName, style: text.titleSmall),
                Text(
                  '${first.brand} · ${first.brandGroup.label}',
                  style: text.bodySmall?.copyWith(color: context.colors.inkMuted),
                ),
                if (first.accords.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: AppTokens.spacingXs),
                    child: Text(
                      'Lengkapi notes',
                      style: text.labelMedium?.copyWith(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                for (final b in group.bottles) ...[
                  const SizedBox(height: AppTokens.spacingSm),
                  if (b.isSmall) ...[
                    KindBadge(b.kind),
                    const SizedBox(height: AppTokens.spacingXs),
                  ],
                  if (b.isActive)
                    RemainingBar(b)
                  else
                    Text(b.status.label, style: text.labelLarge),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
