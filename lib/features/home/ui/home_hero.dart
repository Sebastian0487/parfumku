import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/round_icon_button.dart';
import '../../recommendation/ui/recommendation_providers.dart';
import '../../usage/domain/usage_entry.dart';
import '../../usage/ui/usage_providers.dart';
import '../../bottle/ui/animated_bottle.dart';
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

    final todaySprays = _spraysToday(
      ref.watch(recentUsageProvider).value ?? const [],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                onTap: () => context.push('/profil'),
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.spacingXs),
                  child: Row(
                    children: [
                      const ProfileAvatar(),
                      const SizedBox(width: AppTokens.spacingSm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${_greeting(DateTime.now())}, $name',
                              style: text.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              todaySprays == 0
                                  ? 'Belum semprot hari ini'
                                  : '$todaySprays semprot hari ini',
                              style: text.bodySmall?.copyWith(
                                color: AppTokens.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            RoundIconButton(
              tooltip: 'Preferensi Beranda',
              icon: const Icon(Icons.tune),
              onPressed: () => context.push('/preferensi'),
            ),
          ],
        ),
        const SizedBox(height: AppTokens.spacingSm),
        if (current != null)
          Padding(
            padding: const EdgeInsets.only(
              left: AppTokens.spacingXs,
              top: AppTokens.spacingMd,
              bottom: AppTokens.spacingSm,
            ),
            child: AnimatedSwitcher(
              duration: AppTokens.durNav,
              layoutBuilder: (top, previous) => Stack(
                alignment: Alignment.topLeft,
                children: [...previous, ?top],
              ),
              child: Column(
                key: ValueKey(current.bottle.bottleId),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    current.bottle.perfumeName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: text.headlineSmall?.copyWith(height: 1.1),
                  ),
                  Text(
                    current.bottle.brand,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodyMedium?.copyWith(color: AppTokens.inkMuted),
                  ),
                ],
              ),
            ),
          ),
        Expanded(
          child: current == null
              ? Center(child: _EmptyHero())
              : Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: _Stage(
                        color: heroLiquidColor(current),
                        art: heroArtPath(current),
                      ),
                    ),
                    Positioned.fill(
                      child: _DepletionArc(bottleId: current.bottle.bottleId),
                    ),
                    PageView.builder(
                      controller: _pages,
                      itemCount: entries.length,
                      onPageChanged: ref.read(heroIndexProvider.notifier).show,
                      itemBuilder: (context, i) =>
                          _HeroBottle(entry: entries[i]),
                    ),
                    if (entries.length > 1)
                      Align(
                        alignment: Alignment.centerRight,
                        child: RoundIconButton(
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
        // Reserved for upcoming info under the bottle.
        if (current != null) const SizedBox(height: AppTokens.spacingMd),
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
                      color: i == index ? AppTokens.brand : AppTokens.inkFaint,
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

String _greeting(DateTime now) => switch (now.hour) {
  >= 4 && < 11 => 'Selamat pagi',
  >= 11 && < 15 => 'Selamat siang',
  >= 15 && < 18 => 'Selamat sore',
  _ => 'Selamat malam',
};

int _spraysToday(List<UsageEntryWithBottle> usage) {
  final now = DateTime.now();
  final start = DateTime(now.year, now.month, now.day);
  return usage
      .where((u) => !u.entry.usedAt.isBefore(start))
      .fold(0, (sum, u) => sum + u.entry.sprays);
}

/// Soft arch "stage" behind the bottle, tinted from the liquid colour.
class _Stage extends StatelessWidget {
  const _Stage({required this.color, this.art});

  final Color color;
  final String? art;

  @override
  Widget build(BuildContext context) {
    // Light at the top, a little deeper at the floor, always lighter than the
    // liquid so the bottle keeps reading against it.
    final top = Color.lerp(color, AppTokens.bg, 0.84)!;
    final bottom = Color.lerp(color, AppTokens.bg, 0.58)!;
    const shape = BorderRadius.vertical(
      top: Radius.circular(999),
      bottom: Radius.circular(AppTokens.radiusXl),
    );
    return Align(
      alignment: Alignment.bottomCenter,
      child: FractionallySizedBox(
        widthFactor: 0.9,
        heightFactor: 1,
        child: AnimatedContainer(
          duration: AppTokens.durLiquid,
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            borderRadius: shape,
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.4),
                offset: const Offset(0, 16),
                blurRadius: 26,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: shape,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AnimatedContainer(
                  duration: AppTokens.durLiquid,
                  curve: Curves.easeOutCubic,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [top, bottom],
                    ),
                  ),
                ),
                AnimatedSwitcher(
                  duration: AppTokens.durLiquid,
                  // Default switcher layout is loose; the photo must cover the stage.
                  layoutBuilder: (top, previous) => Stack(
                    fit: StackFit.expand,
                    children: [...previous, ?top],
                  ),
                  child: art == null
                      ? const SizedBox.shrink()
                      : Image.asset(
                          art!,
                          key: ValueKey(art),
                          fit: BoxFit.cover,
                          // No file yet for this key: keep the plain stage.
                          errorBuilder: (_, _, _) => const SizedBox.shrink(),
                        ),
                ),
                if (art != null)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [bottom.withValues(alpha: 0), bottom],
                        stops: const [0.78, 1],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroBottle extends StatelessWidget {
  const _HeroBottle({required this.entry});

  final HomeEntry entry;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      // Bottom-aligned and 93% tall so the cap clears the stage arch.
      builder: (context, c) => Align(
        alignment: Alignment.bottomCenter,
        child: AnimatedBottle(
          shape: entry.shape,
          fraction: entry.bottle.remainingFraction,
          color: heroLiquidColor(entry),
          height: min(c.maxHeight * 0.93, c.maxWidth / kBottleAspect),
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
        color: AppTokens.surface,
        borderRadius: BorderRadius.circular(AppTokens.radiusXl),
        boxShadow: AppTokens.shadowSoft,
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

/// "±6 bulan untuk habis" written along the outside of the stage arch.
class _DepletionArc extends ConsumerWidget {
  const _DepletionArc({required this.bottleId});

  final int bottleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estimate = ref.watch(depletionProvider(bottleId));
    if (estimate == null) return const SizedBox.shrink();
    final text = estimate.daysLeft >= 60
        ? '±${(estimate.daysLeft / 30).round()} bulan untuk habis'
        : '±${estimate.daysLeft} hari untuk habis';
    return IgnorePointer(
      child: Semantics(
        label: 'Perkiraan habis $text',
        child: CustomPaint(
          painter: _ArcTextPainter(
            text: text,
            style: Theme.of(context).textTheme.labelLarge!.copyWith(
              color: AppTokens.ink,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _ArcTextPainter extends CustomPainter {
  _ArcTextPainter({required this.text, required this.style});

  final String text;
  final TextStyle style;

  @override
  void paint(Canvas canvas, Size size) {
    // Matches _Stage: 90% wide, arch radius = half its width, top at y=0.
    final r = size.width * 0.45;
    final center = Offset(size.width / 2, r);
    final radius = r + 6;
    final icon = Icons.schedule;
    final glyphs = <TextPainter>[
      TextPainter(
        text: TextSpan(
          text: String.fromCharCode(icon.codePoint),
          style: style.copyWith(
            fontFamily: icon.fontFamily,
            package: icon.fontPackage,
            fontSize: (style.fontSize ?? 14) + 2,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(),
      for (final ch in ' $text'.split(''))
        TextPainter(
          text: TextSpan(text: ch, style: style),
          textDirection: TextDirection.ltr,
        )..layout(),
    ];
    var angle = -72 * pi / 180;
    for (final g in glyphs) {
      final half = g.width / 2 / radius;
      final mid = angle + half;
      canvas
        ..save()
        ..translate(
          center.dx + radius * cos(mid),
          center.dy + radius * sin(mid),
        )
        ..rotate(mid + pi / 2);
      g.paint(canvas, Offset(-g.width / 2, -g.height));
      canvas.restore();
      angle += half * 2;
    }
  }

  @override
  bool shouldRepaint(_ArcTextPainter old) =>
      old.text != text || old.style != style;
}
