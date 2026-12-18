import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/share_image.dart';
import '../domain/recap.dart';
import 'recap_cards.dart';
import 'recap_providers.dart';

class RecapScreen extends ConsumerStatefulWidget {
  const RecapScreen({super.key, required this.period});

  final RecapPeriod period;

  @override
  ConsumerState<RecapScreen> createState() => _RecapScreenState();
}

class _RecapScreenState extends ConsumerState<RecapScreen> {
  late RecapPeriod _period = widget.period;
  final _shareKey = GlobalKey();

  bool get _canGoNext => !_period.next.start.isAfter(DateTime.now());

  void _toggleYear() => setState(() {
    final now = DateTime.now();
    _period = _period.isYear
        ? (_period.year == now.year
              ? RecapPeriod.month(now.year, now.month)
              : RecapPeriod.month(_period.year, 12))
        : RecapPeriod.year(_period.year);
  });

  @override
  Widget build(BuildContext context) {
    final recap = ref.watch(recapProvider(_period));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          key: const Key('recapPrevious'),
          tooltip: 'Periode sebelumnya',
          icon: const Icon(Icons.chevron_left),
          onPressed: () => setState(() => _period = _period.previous),
        ),
        title: Text(_period.label),
        centerTitle: true,
        actions: [
          IconButton(
            key: const Key('recapNext'),
            tooltip: 'Periode berikutnya',
            icon: const Icon(Icons.chevron_right),
            onPressed: _canGoNext
                ? () => setState(() => _period = _period.next)
                : null,
          ),
          TextButton(
            onPressed: _toggleYear,
            child: Text(_period.isYear ? 'Bulanan' : 'Tahunan'),
          ),
          IconButton(
            tooltip: 'Tutup',
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ],
      ),
      body: recap.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(message: 'Gagal memuat rekap: $e'),
        data: (r) {
          final cards = recapCards(r);
          if (cards.isEmpty) {
            return const EmptyState(
              message: 'Belum ada cukup data untuk periode ini',
            );
          }
          return _Story(
            key: ValueKey(_period),
            recap: r,
            cards: cards,
            shareKey: _shareKey,
          );
        },
      ),
    );
  }
}

class _Story extends StatefulWidget {
  const _Story({
    super.key,
    required this.recap,
    required this.cards,
    required this.shareKey,
  });

  final Recap recap;
  final List<RecapCard> cards;
  final GlobalKey shareKey;

  @override
  State<_Story> createState() => _StoryState();
}

class _StoryState extends State<_Story> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    const colors = AppTokens.recapBackgrounds;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTokens.gutter,
            vertical: AppTokens.spacing12,
          ),
          child: Row(
            children: [
              for (var i = 0; i < widget.cards.length; i++)
                Expanded(
                  child: Container(
                    height: 4,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: i <= _page
                          ? colors[i % colors.length]
                          : AppTokens.familyLainnya,
                      borderRadius: BorderRadius.circular(AppTokens.radiusPill),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: PageView.builder(
            itemCount: widget.cards.length,
            onPageChanged: (p) => setState(() => _page = p),
            itemBuilder: (context, i) => RecapCardView(
              card: widget.cards[i],
              recap: widget.recap,
              background: colors[i % colors.length],
              shareKey: widget.shareKey,
              onShare: () => shareWidgetImage(
                widget.shareKey,
                fileName: 'rekap-parfumku.png',
                text: 'Rekap Parfumku · ${widget.recap.period.label}',
              ),
            ),
          ),
        ),
      ],
    );
  }
}
