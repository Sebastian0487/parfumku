import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glow_card.dart';
import '../domain/recap.dart';

class RecapHomeCard extends StatelessWidget {
  const RecapHomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final offer = homeRecapOffer(DateTime.now());
    final p = offer.period;
    final text = Theme.of(context).textTheme;
    const on = TextStyle(color: AppTokens.onBrand);
    return GlowCard(
      tone: GlowTone.brand,
      onTap: () => context.push('/rekap?y=${p.year}&m=${p.month}'),
      child: Row(
        children: [
          const Icon(Icons.auto_stories_outlined),
          const SizedBox(width: AppTokens.spacingSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  offer.ready
                      ? 'Rekap ${p.label} sudah siap'
                      : 'Rekap ${p.label}',
                  style: text.titleSmall?.merge(on),
                ),
                Text('Lihat cerita parfummu', style: text.bodySmall?.merge(on)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
