import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/format/formatters.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glow_card.dart';
import '../../../core/widgets/section_header.dart';
import '../domain/compare.dart';
import 'compare_picker.dart';

const _longevityMax = 5;
const _sillageMax = 4;

class CompareScreen extends ConsumerStatefulWidget {
  const CompareScreen({super.key, this.initialPerfumeId});

  /// Parfum koleksi yang langsung mengisi slot A.
  final int? initialPerfumeId;

  @override
  ConsumerState<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends ConsumerState<CompareScreen> {
  CompareSide? _a;
  CompareSide? _b;

  @override
  void initState() {
    super.initState();
    if (widget.initialPerfumeId != null) _loadInitial(widget.initialPerfumeId!);
  }

  Future<void> _loadInitial(int perfumeId) async {
    final bottles = await ref.read(bottleSnapshotsProvider.future);
    final bottle = bottles.where((b) => b.perfumeId == perfumeId).firstOrNull;
    if (bottle == null || !mounted) return;
    final side = await compareSideForBottle(ref, bottle);
    if (mounted) setState(() => _a = side);
  }

  Future<void> _pick(bool first) async {
    final side = await showComparePicker(context);
    if (side == null || !mounted) return;
    setState(() => first ? _a = side : _b = side);
  }

  @override
  Widget build(BuildContext context) {
    final a = _a;
    final b = _b;
    return Scaffold(
      appBar: AppBar(title: const Text('Bandingkan parfum')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.gutter),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _SlotCard(tag: 'A', side: a, onTap: () => _pick(true)),
              ),
              const SizedBox(width: AppTokens.spacingSm),
              Expanded(
                child: _SlotCard(tag: 'B', side: b, onTap: () => _pick(false)),
              ),
            ],
          ),
          if (a == null || b == null)
            const Padding(
              padding: EdgeInsets.only(top: AppTokens.spacingLg),
              child: Text(
                'Pilih dua parfum dari koleksi atau katalog untuk melihat '
                'kemiripan aroma, notes, daya tahan, sillage, musim, dan harga.',
                textAlign: TextAlign.center,
              ),
            )
          else
            _Result(a: a, b: b),
        ],
      ),
    );
  }
}

class _SlotCard extends StatelessWidget {
  const _SlotCard({required this.tag, required this.side, required this.onTap});

  final String tag;
  final CompareSide? side;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final s = side;
    return GlowCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppTokens.spacing12),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 72),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Parfum $tag',
              style: text.labelMedium?.copyWith(color: context.colors.inkMuted),
            ),
            const SizedBox(height: AppTokens.spacingXs),
            if (s == null)
              Row(
                children: [
                  const Icon(Icons.add, size: 18),
                  const SizedBox(width: AppTokens.spacingXs),
                  Text('Pilih parfum', style: text.titleSmall),
                ],
              )
            else ...[
              Text(
                s.name,
                style: text.titleSmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                s.brand,
                style: text.bodySmall?.copyWith(color: context.colors.inkMuted),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

String _similarityWord(double s) {
  if (s >= 0.75) return 'Sangat mirip';
  if (s >= 0.5) return 'Cukup mirip';
  if (s >= 0.25) return 'Agak berbeda';
  return 'Sangat berbeda';
}

class _Result extends StatelessWidget {
  const _Result({required this.a, required this.b});

  final CompareSide a;
  final CompareSide b;

  @override
  Widget build(BuildContext context) {
    final r = compare(a, b);
    final text = Theme.of(context).textTheme;
    final sim = r.similarity;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader('Kemiripan aroma'),
        GlowCard(
          tone: GlowTone.brand,
          child: sim == null
              ? Text(
                  'Salah satu parfum belum punya accord, kemiripan belum bisa '
                  'dihitung.',
                  style: text.bodyMedium?.copyWith(color: AppTokens.onBrand),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${(sim * 100).round()}% · ${_similarityWord(sim)}',
                      style: text.headlineSmall?.copyWith(
                        color: AppTokens.onBrand,
                      ),
                    ),
                    const SizedBox(height: AppTokens.spacingSm),
                    LinearProgressIndicator(
                      value: sim,
                      minHeight: 8,
                      color: AppTokens.onBrand,
                      backgroundColor: AppTokens.onBrand.withValues(alpha: 0.3),
                    ),
                  ],
                ),
        ),
        const SectionHeader('Accord'),
        _ChipGroup(label: 'Sama', items: r.sharedAccords, highlight: true),
        _ChipGroup(label: 'Hanya ${a.name}', items: r.onlyA),
        _ChipGroup(label: 'Hanya ${b.name}', items: r.onlyB),
        const SectionHeader('Notes yang sama'),
        Text(
          r.sharedNotes.isEmpty
              ? 'Tidak ada notes yang sama.'
              : r.sharedNotes.join(', '),
        ),
        const SectionHeader('Perbandingan'),
        GlowCard(
          child: Column(
            children: [
              _MetricRow(
                label: 'Daya tahan',
                a: _scale(a.longevity, _longevityMax),
                b: _scale(b.longevity, _longevityMax),
                winner: _higher(a.longevity, b.longevity),
              ),
              _MetricRow(
                label: 'Sillage',
                a: _scale(a.sillage, _sillageMax),
                b: _scale(b.sillage, _sillageMax),
                winner: _higher(a.sillage, b.sillage),
              ),
              _MetricRow(
                label: 'Musim terkuat',
                a: a.seasons == null ? '—' : strongestSeason(a.seasons!).label,
                b: b.seasons == null ? '—' : strongestSeason(b.seasons!).label,
              ),
              _MetricRow(
                label: 'Harga per ml',
                a: _perMl(a.pricePerMl),
                b: _perMl(b.pricePerMl),
                winner: _higher(
                  a.pricePerMl == null ? null : -a.pricePerMl!,
                  b.pricePerMl == null ? null : -b.pricePerMl!,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTokens.spacingXs),
        Text(
          'Daya tahan, sillage, dan musim dari suara pengguna Fragrantica '
          '(katalog). Harga koleksi adalah harga beli Anda.',
          style: text.bodySmall?.copyWith(color: context.colors.inkMuted),
        ),
      ],
    );
  }

  String _scale(double? v, int max) =>
      v == null ? '—' : '${v.toStringAsFixed(1).replaceAll('.', ',')}/$max';

  String _perMl(double? v) => v == null ? '—' : '${formatRupiah(v.round())}/ml';

  /// 0 = A lebih tinggi, 1 = B lebih tinggi, null = seri atau tak ada data.
  int? _higher(double? x, double? y) {
    if (x == null || y == null || x == y) return null;
    return x > y ? 0 : 1;
  }
}

class _ChipGroup extends StatelessWidget {
  const _ChipGroup({
    required this.label,
    required this.items,
    this.highlight = false,
  });

  final String label;
  final List<String> items;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTokens.spacingSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: text.labelMedium?.copyWith(color: context.colors.inkMuted),
          ),
          const SizedBox(height: AppTokens.spacingXs),
          Wrap(
            spacing: AppTokens.spacingSm,
            runSpacing: AppTokens.spacingXs,
            children: [
              for (final i in items)
                Chip(
                  label: Text(i),
                  visualDensity: VisualDensity.compact,
                  backgroundColor: highlight ? context.colors.surfaceTint : null,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricRow extends StatelessWidget {
  const _MetricRow({
    required this.label,
    required this.a,
    required this.b,
    this.winner,
  });

  final String label;
  final String a;
  final String b;
  final int? winner;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    TextStyle? style(int side) => winner == side
        ? text.titleSmall?.copyWith(color: AppTokens.brand)
        : text.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppTokens.spacingSm),
      child: Row(
        children: [
          Expanded(child: Text(a, style: style(0))),
          Expanded(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: text.labelMedium?.copyWith(color: context.colors.inkMuted),
            ),
          ),
          Expanded(
            child: Text(b, textAlign: TextAlign.end, style: style(1)),
          ),
        ],
      ),
    );
  }
}
