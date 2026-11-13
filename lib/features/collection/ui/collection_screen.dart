import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../domain/collection_grouping.dart';
import 'remaining_bar.dart';

class CollectionScreen extends ConsumerStatefulWidget {
  const CollectionScreen({super.key});

  @override
  ConsumerState<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends ConsumerState<CollectionScreen> {
  bool _showActive = true;

  @override
  Widget build(BuildContext context) {
    final snapshots = ref.watch(bottleSnapshotsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Koleksi')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/koleksi/tambah'),
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: snapshots.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: 'Gagal memuat koleksi: $e'),
        data: (bottles) {
          final groups = groupByPerfume(bottles, active: _showActive);
          return ListView(
            padding: const EdgeInsets.all(AppTokens.spacingMd),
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
              const SizedBox(height: AppTokens.spacingMd),
              if (groups.isEmpty)
                EmptyState(
                  message: _showActive
                      ? 'Belum ada parfum. Tambah parfum pertama Anda.'
                      : 'Belum ada botol yang habis atau terjual.',
                ),
              for (final g in groups) ...[
                _PerfumeCard(group: g),
                const SizedBox(height: AppTokens.spacingSm),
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
    return AppCard(
      onTap: () => context.push('/koleksi/${group.perfumeId}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(first.perfumeName, style: text.titleMedium),
          Text(
            '${first.brand} · ${first.brandGroup.label}',
            style: text.bodySmall,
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
            if (b.isActive)
              RemainingBar(b)
            else
              Text(b.status.label, style: text.labelLarge),
          ],
        ],
      ),
    );
  }
}
