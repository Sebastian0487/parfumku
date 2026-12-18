import 'package:flutter/material.dart';

import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../../insights/domain/scent_dna.dart';
import '../domain/recap.dart';

class RecapCardView extends StatelessWidget {
  const RecapCardView({
    super.key,
    required this.card,
    required this.recap,
    required this.background,
    this.onShare,
    this.shareKey,
  });

  final RecapCard card;
  final Recap recap;
  final Color background;
  final VoidCallback? onShare;
  final GlobalKey? shareKey;

  @override
  Widget build(BuildContext context) {
    final r = recap;
    final content = switch (card) {
      RecapCard.opening => _Lines(
        title: 'Rekap Parfumku',
        big: r.period.label,
        lines: const ['Geser untuk melihat ceritamu →'],
      ),
      RecapCard.total => _Lines(
        title: 'Total periode ini',
        big: '${r.sprays} semprot',
        lines: [
          '${formatMl(r.ml)} parfum terpakai',
          'Kamu wangi ${r.daysWorn} dari ${r.totalDays} hari',
        ],
      ),
      RecapCard.streak => _Lines(
        title: 'Rekor wangi beruntun',
        big: '${r.longestStreak} hari',
        lines: const ['berturut-turut tanpa absen'],
      ),
      RecapCard.champions => _Lines(
        title: 'Parfum juaramu',
        big: r.top.first.bottle.perfumeName,
        lines: [
          for (var i = 0; i < r.top.length; i++)
            '#${i + 1} ${r.top[i].bottle.label} · ${r.top[i].sprays} semprot',
        ],
      ),
      RecapCard.aroma => _Lines(
        title: 'Aroma dominan',
        big: 'Aroma ${r.topFamily!.label}',
        lines: [?r.aromaSentence],
      ),
      RecapCard.habit => _Lines(
        title: 'Kebiasaanmu',
        big: switch (r.wearTime) {
          WearTime.malam => 'Si pemakai malam',
          WearTime.siang => 'Si pemakai siang',
          WearTime.kapanSaja => 'Wangi kapan saja',
        },
        lines: const [],
      ),
      RecapCard.collection => _Lines(
        title: 'Koleksimu',
        big: 'Koleksi bergerak',
        lines: [
          if (r.bought > 0) '${r.bought} botol baru',
          if (r.emptied > 0) '${r.emptied} botol dihabiskan',
          if (r.sold > 0) '${r.sold} botol dijual',
        ],
      ),
      RecapCard.money => _Lines(
        title: 'Uang parfum',
        big: formatRupiah(r.net),
        lines: [
          'Belanja ${formatRupiah(r.spent)}',
          'Penjualan ${formatRupiah(r.earned)}',
        ],
      ),
      RecapCard.adventure => _Lines(
        title: 'Petualangan aroma',
        big: '${r.tried} parfum dicoba',
        lines: ['${r.liked} di antaranya kamu sukai'],
      ),
      RecapCard.closing => _Lines(
        title: 'Rekap Parfumku · ${r.period.label}',
        big: '${r.sprays} semprot',
        lines: [
          'Wangi ${r.daysWorn} dari ${r.totalDays} hari',
          if (r.top.isNotEmpty) 'Juara: ${r.top.first.bottle.label}',
          if (r.topFamily != null) 'Aroma ${r.topFamily!.label}',
        ],
      ),
    };

    const halo = Color(0x1FFFFFFF);
    final panel = ColoredBox(
      color: background,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const Positioned(
            top: -70,
            right: -60,
            child: _Halo(size: 220, color: halo),
          ),
          const Positioned(
            bottom: -90,
            left: -70,
            child: _Halo(size: 260, color: halo),
          ),
          Padding(
            padding: const EdgeInsets.all(AppTokens.spacingXl),
            child: Center(child: content),
          ),
        ],
      ),
    );
    if (card != RecapCard.closing) return panel;
    return Column(
      children: [
        Expanded(
          child: RepaintBoundary(key: shareKey, child: panel),
        ),
        ColoredBox(
          color: background,
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.spacingMd),
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppTokens.surface,
                foregroundColor: AppTokens.ink,
                shadowColor: Colors.transparent,
              ),
              onPressed: onShare,
              icon: const Icon(Icons.share_outlined),
              label: const Text('Bagikan'),
            ),
          ),
        ),
      ],
    );
  }
}

class _Halo extends StatelessWidget {
  const _Halo({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: DecoratedBox(
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    ),
  );
}

class _Lines extends StatelessWidget {
  const _Lines({required this.title, required this.big, required this.lines});

  final String title;
  final String big;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    const color = Colors.white;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: text.titleMedium?.copyWith(color: color),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppTokens.spacingMd),
        Text(
          big,
          style: text.displaySmall?.copyWith(color: color),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppTokens.spacingMd),
        for (final line in lines)
          Padding(
            padding: const EdgeInsets.only(bottom: AppTokens.spacingXs),
            child: Text(
              line,
              style: text.bodyLarge?.copyWith(color: color),
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }
}
