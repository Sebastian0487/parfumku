import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_tokens.dart';
import '../../bottle/ui/animated_bottle.dart';
import '../../bottle/ui/vertical_name.dart';
import '../../profile/ui/profile_avatar.dart';
import '../../profile/ui/profile_providers.dart';
import '../domain/home_slots.dart';

class HomeHero extends ConsumerStatefulWidget {
  const HomeHero({super.key});

  @override
  ConsumerState<HomeHero> createState() => _HomeHeroState();
}

class _HomeHeroState extends ConsumerState<HomeHero> {
  late final PageController _pages = PageController(
    initialPage: ref.read(heroIndexProvider),
  );

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _next(int count) {
    if (count < 2) return;
    final current = ref.read(heroIndexProvider) % count;
    final target = (current + 1) % count;
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduce || target == 0) {
      _pages.jumpToPage(target);
    } else {
      _pages.animateToPage(
        target,
        duration: AppTokens.durNav * 2,
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = ref.watch(profileNameProvider).value ?? '';
    final entries = ref.watch(homeEntriesProvider);
    final current = ref.watch(currentHeroEntryProvider);
    final index = entries.isEmpty
        ? 0
        : ref.watch(heroIndexProvider) % entries.length;
    final text = Theme.of(context).textTheme;
    if (entries.isNotEmpty &&
        _pages.hasClients &&
        (_pages.page?.round() ?? 0) >= entries.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (_pages.hasClients) _pages.jumpToPage(0);
        ref.read(heroIndexProvider.notifier).show(0);
      });
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: () => context.push('/profil'),
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spacingXs),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const ProfileAvatar(),
                    const SizedBox(width: AppTokens.spacingSm),
                    Text(name, style: text.titleMedium),
                  ],
                ),
              ),
            ),
            const Spacer(),
            IconButton(
              tooltip: 'Preferensi Beranda',
              icon: const Icon(Icons.tune),
              onPressed: () => context.push('/preferensi'),
            ),
          ],
        ),
        const SizedBox(height: AppTokens.spacingMd),
        Expanded(
          child: current == null
              ? Center(child: _EmptyHero())
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 92,
                      child: Center(
                        child: AnimatedSwitcher(
                          duration: AppTokens.durNav,
                          child: VerticalName(
                            current.bottle.perfumeName,
                            key: ValueKey(current.bottle.bottleId),
                            brand: current.bottle.brand,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: PageView.builder(
                        controller: _pages,
                        itemCount: entries.length,
                        onPageChanged: ref
                            .read(heroIndexProvider.notifier)
                            .show,
                        itemBuilder: (context, i) =>
                            _HeroBottle(entry: entries[i]),
                      ),
                    ),
                    SizedBox(
                      width: 56,
                      child: entries.length < 2
                          ? null
                          : IconButton.outlined(
                              tooltip: 'Parfum berikutnya',
                              icon: const ImageIcon(
                                AssetImage('assets/icon/swipe-right.png'),
                              ),
                              onPressed: () => _next(entries.length),
                            ),
                    ),
                  ],
                ),
        ),
        if (entries.length > 1)
          Padding(
            padding: const EdgeInsets.only(top: AppTokens.spacingSm),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < entries.length; i++)
                  AnimatedContainer(
                    duration: AppTokens.durNav,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: i == index ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == index ? AppTokens.ink : AppTokens.edge,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _HeroBottle extends StatelessWidget {
  const _HeroBottle({required this.entry});

  final HomeEntry entry;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) => Center(
        child: AnimatedBottle(
          shape: entry.shape,
          fraction: entry.bottle.remainingFraction,
          color: heroLiquidColor(entry),
          height: min(c.maxHeight, c.maxWidth / kBottleAspect),
        ),
      ),
    );
  }
}

class _EmptyHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppTokens.heroBottleHeight * 0.7,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppTokens.card,
        borderRadius: BorderRadius.circular(AppTokens.radiusLg),
        border: Border.all(color: AppTokens.edge, width: 1.5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.water_drop_outlined,
            size: 48,
            color: AppTokens.inkMuted,
          ),
          const SizedBox(height: AppTokens.spacingSm),
          const Text('Koleksimu masih kosong'),
          const SizedBox(height: AppTokens.spacingMd),
          FilledButton.icon(
            onPressed: () => context.push('/koleksi/tambah'),
            icon: const Icon(Icons.add),
            label: const Text('Tambah parfum pertama'),
          ),
        ],
      ),
    );
  }
}
