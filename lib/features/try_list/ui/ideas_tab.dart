import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/domain/scent.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../../recommendation/domain/recommender.dart';
import '../../recommendation/ui/recommendation_providers.dart';
import 'perfume_summary.dart';

class IdeasTab extends ConsumerStatefulWidget {
  const IdeasTab({super.key});

  @override
  ConsumerState<IdeasTab> createState() => _IdeasTabState();
}

class _IdeasTabState extends ConsumerState<IdeasTab> {
  String? _gender;
  BrandGroup? _group;
  bool _fresh = false;

  @override
  Widget build(BuildContext context) {
    final result = ref.watch(
      recommendationsProvider((gender: _gender, group: _group)),
    );
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppTokens.gutter,
            AppTokens.spacingSm,
            AppTokens.gutter,
            0,
          ),
          child: SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Sesuai seleramu')),
              ButtonSegment(value: true, label: Text('Keluar dari kebiasaan')),
            ],
            selected: {_fresh},
            onSelectionChanged: (s) => setState(() => _fresh = s.first),
          ),
        ),
        _filters(),
        Expanded(
          child: result.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => EmptyState(message: 'Gagal memuat ide: $e'),
            data: (r) => _list(_fresh ? r.fresh : r.similar),
          ),
        ),
      ],
    );
  }

  Widget _filters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: AppTokens.gutter,
        vertical: AppTokens.spacing12,
      ),
      child: Row(
        children: [
          for (final (value, label) in const [
            (null, 'Semua'),
            ('male', 'Pria'),
            ('female', 'Wanita'),
          ])
            Padding(
              padding: const EdgeInsets.only(right: AppTokens.spacingSm),
              child: ChoiceChip(
                label: Text(label),
                selected: _gender == value,
                onSelected: (_) => setState(() => _gender = value),
              ),
            ),
          const SizedBox(width: AppTokens.spacingMd),
          for (final group in [null, ...BrandGroup.values])
            Padding(
              padding: const EdgeInsets.only(right: AppTokens.spacingSm),
              child: ChoiceChip(
                label: Text(group?.label ?? 'Semua asal'),
                selected: _group == group,
                onSelected: (_) => setState(() => _group = group),
              ),
            ),
        ],
      ),
    );
  }

  Widget _list(List<Recommendation> items) {
    if (items.isEmpty) {
      return const EmptyState(
        message:
            'Belum ada ide. Tambah minimal 1 parfum (dengan notes) ke koleksi dulu.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppTokens.gutter,
        0,
        AppTokens.gutter,
        AppTokens.spacingLg,
      ),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppTokens.spacing12),
      itemBuilder: (context, i) => _IdeaCard(items[i]),
    );
  }
}

class _IdeaCard extends ConsumerWidget {
  const _IdeaCard(this.item);

  final Recommendation item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PerfumeSummary(perfume: item.perfume),
          const SizedBox(height: AppTokens.spacingSm),
          Text(
            item.reason,
            style: text.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () =>
                  ref.read(tryRepositoryProvider).add(item.perfume.id),
              child: const Text('+ Mau dicoba'),
            ),
          ),
        ],
      ),
    );
  }
}
