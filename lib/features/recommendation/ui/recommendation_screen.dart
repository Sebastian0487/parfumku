import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/scent.dart';
import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../domain/recommender.dart';
import 'recommendation_providers.dart';

class RecommendationScreen extends ConsumerStatefulWidget {
  const RecommendationScreen({super.key});

  @override
  ConsumerState<RecommendationScreen> createState() =>
      _RecommendationScreenState();
}

class _RecommendationScreenState extends ConsumerState<RecommendationScreen> {
  String? _gender;
  BrandGroup? _group;

  @override
  Widget build(BuildContext context) {
    final result = ref.watch(
      recommendationsProvider((gender: _gender, group: _group)),
    );
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Rekomendasi'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Sesuai seleramu'),
              Tab(text: 'Coba yang baru'),
            ],
          ),
        ),
        body: Column(
          children: [
            _filters(),
            Expanded(
              child: result.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) =>
                    EmptyState(message: 'Gagal memuat rekomendasi: $e'),
                data: (r) =>
                    TabBarView(children: [_list(r.similar), _list(r.fresh)]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: AppTokens.spacingMd,
        vertical: AppTokens.spacingSm,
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
            'Belum ada rekomendasi. Tambah minimal 1 parfum (dengan notes) dulu.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(AppTokens.spacingMd),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppTokens.spacingSm),
      itemBuilder: (context, i) => _RecommendationCard(items[i]),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard(this.item);

  final Recommendation item;

  @override
  Widget build(BuildContext context) {
    final p = item.perfume;
    final text = Theme.of(context).textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(p.name, style: text.titleMedium),
          Text('${p.brand} · ${p.brandGroup.label}', style: text.bodySmall),
          if (formatPriceSize(p.priceIdr, p.sizeMl) case final price?)
            Text(price, style: text.labelLarge),
          const SizedBox(height: AppTokens.spacingSm),
          Wrap(
            spacing: AppTokens.spacingSm,
            children: [
              for (final a in p.accordNames.take(3))
                Chip(label: Text(a), visualDensity: VisualDensity.compact),
            ],
          ),
          const SizedBox(height: AppTokens.spacingSm),
          Text(
            item.reason,
            style: text.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }
}
