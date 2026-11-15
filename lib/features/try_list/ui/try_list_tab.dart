import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../../collection/ui/add_perfume_screen.dart';
import '../domain/try_item.dart';
import 'catalog_picker_sheet.dart';
import 'perfume_summary.dart';
import 'try_providers.dart';
import 'verdict_sheet.dart';

enum _Filter { all, untried, liked }

class TryListTab extends ConsumerStatefulWidget {
  const TryListTab({super.key});

  @override
  ConsumerState<TryListTab> createState() => _TryListTabState();
}

class _TryListTabState extends ConsumerState<TryListTab> {
  _Filter _filter = _Filter.all;

  bool _matches(TryEntry e) => switch (_filter) {
    _Filter.all => true,
    _Filter.untried => e.item.verdict == null,
    _Filter.liked => e.item.verdict == TryVerdict.like,
  };

  @override
  Widget build(BuildContext context) {
    final entries = ref.watch(tryEntriesProvider);
    return ListView(
      padding: const EdgeInsets.all(AppTokens.spacingMd),
      children: [
        SegmentedButton<_Filter>(
          segments: const [
            ButtonSegment(value: _Filter.all, label: Text('Semua')),
            ButtonSegment(value: _Filter.untried, label: Text('Belum dicoba')),
            ButtonSegment(value: _Filter.liked, label: Text('Disukai')),
          ],
          selected: {_filter},
          onSelectionChanged: (s) => setState(() => _filter = s.first),
        ),
        const SizedBox(height: AppTokens.spacingSm),
        OutlinedButton.icon(
          onPressed: () => showCatalogPickerSheet(context),
          icon: const Icon(Icons.add),
          label: const Text('Tambah dari katalog'),
        ),
        const SizedBox(height: AppTokens.spacingSm),
        ...entries.when(
          loading: () => [const Center(child: CircularProgressIndicator())],
          error: (e, _) => [EmptyState(message: 'Gagal memuat daftar: $e')],
          data: (all) {
            final shown = all.where(_matches).toList();
            if (shown.isEmpty) {
              return [
                EmptyState(
                  message: all.isEmpty
                      ? 'Belum ada parfum yang mau dicoba. Ambil dari Ide atau katalog.'
                      : 'Tidak ada parfum di filter ini.',
                ),
              ];
            }
            return [
              for (final e in shown) ...[
                _TryCard(entry: e),
                const SizedBox(height: AppTokens.spacingSm),
              ],
            ];
          },
        ),
      ],
    );
  }
}

class _TryCard extends ConsumerWidget {
  const _TryCard({required this.entry});

  final TryEntry entry;

  String _status(TryItem item) {
    final verdict = item.verdict;
    if (verdict == null) return 'Belum dicoba';
    final when = item.triedAt == null ? '' : ' · ${formatDate(item.triedAt!)}';
    return '${verdict.label}$when';
  }

  Future<void> _bought(BuildContext context, WidgetRef ref) async {
    final repo = ref.read(tryRepositoryProvider);
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) => AddPerfumeScreen(
          initial: entry.perfume,
          onSaved: () async {
            await repo.markBought(entry.item.id);
            if (routeContext.mounted) Navigator.of(routeContext).pop();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = entry.item;
    final perfume = entry.perfume;
    final text = Theme.of(context).textTheme;
    final remove = TextButton(
      onPressed: () => ref.read(tryRepositoryProvider).remove(item.id),
      child: const Text('Hapus'),
    );
    if (perfume == null) {
      return AppCard(
        child: Row(
          children: [
            const Expanded(child: Text('Parfum tidak ditemukan di katalog')),
            remove,
          ],
        ),
      );
    }
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PerfumeSummary(perfume: perfume),
          const SizedBox(height: AppTokens.spacingSm),
          Text(_status(item), style: text.labelLarge),
          if (item.note != null) Text(item.note!, style: text.bodyMedium),
          if (item.boughtAt != null)
            Padding(
              padding: const EdgeInsets.only(top: AppTokens.spacingXs),
              child: Text(
                'Sudah dibeli · ${formatDate(item.boughtAt!)}',
                style: text.labelMedium,
              ),
            ),
          Wrap(
            spacing: AppTokens.spacingSm,
            children: [
              FilledButton.tonal(
                onPressed: () => showVerdictSheet(context, item, perfume.name),
                child: const Text('Tandai'),
              ),
              if (item.verdict == TryVerdict.like && item.boughtAt == null)
                OutlinedButton(
                  onPressed: () => _bought(context, ref),
                  child: const Text('Sudah beli'),
                ),
              remove,
            ],
          ),
        ],
      ),
    );
  }
}
