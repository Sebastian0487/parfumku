import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_header.dart';
import '../../collection/domain/collection_models.dart';
import '../../collection/ui/remaining_bar.dart';
import '../../finance/ui/finance_providers.dart';
import '../../insights/ui/balance_card.dart';
import '../../insights/ui/dna_card.dart';
import '../../insights/ui/idle_bottle_card.dart';
import '../../insights/ui/insights_providers.dart';
import '../../usage/ui/spray_sheet.dart';
import '../../recap/ui/recap_home_card.dart';
import '../../today/ui/today_card.dart';
import '../../try_list/ui/sample_decision_card.dart';
import '../../try_list/ui/try_providers.dart';
import 'home_hero.dart';
import 'home_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final snapshots = ref.watch(bottleSnapshotsProvider);
    return Scaffold(
      body: SafeArea(
        child: snapshots.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => EmptyState(message: 'Gagal memuat: $e'),
          data: (bottles) => LayoutBuilder(
            builder: (context, c) => ListView(
              padding: const EdgeInsets.fromLTRB(
                AppTokens.gutter,
                AppTokens.spacingSm,
                AppTokens.gutter,
                AppTokens.spacingLg,
              ),
              children: [
                // First screen = hero + recap, ending just above the spray FAB.
                SizedBox(
                  height: max(c.maxHeight - AppTokens.spacingSm - 12, 460),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Expanded(child: HomeHero()),
                      if (bottles.any((b) => b.isActive)) ...[
                        const SizedBox(height: AppTokens.spacingMd),
                        const RecapHomeCard(),
                      ],
                    ],
                  ),
                ),
                if (bottles.any((b) => b.isActive)) ...[
                  const SizedBox(height: AppTokens.spacingLg),
                  const _HomeBody(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeBody extends ConsumerWidget {
  const _HomeBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quick = ref.watch(quickSprayProvider);
    final idle = ref.watch(idleBottlesProvider);
    final surplus = ref.watch(surplusProvider);
    final low = ref.watch(almostEmptyProvider);
    final top = ref.watch(topUsedThisWeekProvider);
    final spending = ref.watch(monthSpendingProvider);
    final dna = ref.watch(scentDnaProvider);
    final decisions = ref.watch(pendingSampleDecisionsProvider);
    const gap = SizedBox(height: AppTokens.spacingSm);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const TodayCard(),
        for (final b in decisions.take(2)) ...[
          const SizedBox(height: AppTokens.spacingSm),
          SampleDecisionCard(bottle: b),
        ],
        const SectionHeader('Semprot cepat'),
        SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: quick.length,
            separatorBuilder: (_, _) =>
                const SizedBox(width: AppTokens.spacingSm),
            itemBuilder: (context, i) => ActionChip(
              avatar: const Icon(Icons.water_drop_outlined, size: 18),
              label: Text(quick[i].perfumeName),
              onPressed: () => showSprayCounterSheet(context, quick[i]),
            ),
          ),
        ),
        if (idle.isNotEmpty) ...[
          const SectionHeader('Lama tidak dipakai'),
          for (final i in idle) ...[IdleBottleCard(idle: i), gap],
        ],
        if (surplus.isNotEmpty) ...[
          const SectionHeader('Keseimbangan koleksi'),
          for (final s in surplus) ...[BalanceCard(surplus: s), gap],
        ],
        if (dna != null) ...[
          const SectionHeader('DNA Aroma'),
          DnaCard(
            dna: dna,
            compact: true,
            onTap: () => context.push('/profil-aroma'),
          ),
        ],
        if (low.isNotEmpty) ...[
          const SectionHeader('Hampir habis'),
          for (final b in low) ...[_BottleTile(bottle: b), gap],
        ],
        if (top.isNotEmpty) ...[
          const SectionHeader('Paling sering dipakai minggu ini'),
          for (final b in top) ...[_BottleTile(bottle: b), gap],
        ],
        const SectionHeader('Pengeluaran bulan ini'),
        AppCard(
          onTap: () => context.go('/keuangan'),
          child: Row(
            children: [
              const Icon(Icons.account_balance_wallet_outlined),
              const SizedBox(width: AppTokens.spacingSm),
              Expanded(child: Text(formatRupiah(spending.net))),
              Text('belanja ${formatRupiah(spending.totalSpent)}'),
            ],
          ),
        ),
      ],
    );
  }
}

class _BottleTile extends StatelessWidget {
  const _BottleTile({required this.bottle});

  final BottleSnapshot bottle;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.push('/koleksi/${bottle.perfumeId}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(bottle.label, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: AppTokens.spacingXs),
          RemainingBar(bottle),
        ],
      ),
    );
  }
}
