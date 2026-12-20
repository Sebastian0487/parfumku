import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/share_image.dart';
import '../../collection/domain/collection_models.dart';
import '../../home/domain/home_slots.dart';
import '../../profile/ui/profile_providers.dart';
import '../domain/bottle_shape.dart';
import 'bottle_share_card.dart';

/// Pratinjau kartu botol lalu bagikan sebagai gambar. Bentuk dan warna
/// mengikuti pilihan Beranda; belum dipilih → Klasik dan warna keluarga aroma.
Future<void> showBottleShareSheet(
  BuildContext context,
  WidgetRef ref,
  BottleSnapshot bottle,
) {
  final chosen = ref
      .read(homeEntriesProvider)
      .where((e) => e.bottle.perfumeId == bottle.perfumeId)
      .firstOrNull;
  final entry = chosen ?? HomeEntry(bottle: bottle, shape: BottleShape.kotak);
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _ShareSheet(
      card: BottleShareCard(
        shape: entry.shape,
        fraction: bottle.remainingFraction,
        color: heroLiquidColor(
          HomeEntry(
            bottle: bottle,
            shape: entry.shape,
            color: entry.color,
            art: entry.art,
          ),
        ),
        name: bottle.perfumeName,
        brand: bottle.brand,
        accords: [for (final a in bottle.accords) a.accord],
        art: heroArtPath(entry),
      ),
      text: 'Botol ${bottle.perfumeName} · Parfumku',
    ),
  );
}

class _ShareSheet extends StatelessWidget {
  _ShareSheet({required this.card, required this.text});

  final Widget card;
  final String text;
  final _key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppTokens.gutter,
          0,
          AppTokens.gutter,
          AppTokens.gutter,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              heightFactor: 1,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: RepaintBoundary(key: _key, child: card),
              ),
            ),
            const SizedBox(height: AppTokens.spacingMd),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    child: const Text('Tutup'),
                  ),
                ),
                const SizedBox(width: AppTokens.spacing12),
                Expanded(
                  flex: 2,
                  child: FilledButton.icon(
                    onPressed: () => shareWidgetImage(
                      _key,
                      fileName: 'botol-parfumku.png',
                      text: text,
                    ),
                    icon: const Icon(Icons.share_outlined),
                    label: const Text('Bagikan'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
