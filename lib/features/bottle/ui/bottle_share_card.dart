import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';
import '../../home/ui/hero_stage.dart';
import '../domain/bottle_shape.dart';
import 'animated_bottle.dart';
import 'bottle_painter.dart';

const kShareCardAspect = 0.8;
const kShareAccordLimit = 3;

/// Kartu yang dibagikan sebagai gambar. Hanya botol, nama, merek, accord, dan
/// sisa; tanpa harga dan tanpa data pribadi.
class BottleShareCard extends StatelessWidget {
  const BottleShareCard({
    super.key,
    required this.shape,
    required this.fraction,
    required this.color,
    required this.name,
    required this.brand,
    required this.accords,
    this.art,
  });

  final BottleShape shape;
  final double fraction;
  final Color color;
  final String name;
  final String brand;
  final List<String> accords;

  /// Asset path of the scent art on the stage; null = plain tinted stage.
  final String? art;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final percent = (fraction.isNaN ? 0.0 : fraction.clamp(0.0, 1.0)) * 100;
    return AspectRatio(
      aspectRatio: kShareCardAspect,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppTokens.bg,
          borderRadius: BorderRadius.circular(AppTokens.radiusXl),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spacing20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, c) {
                    final h = c.maxHeight;
                    return Stack(
                      children: [
                        Positioned.fill(
                          child: HeroStage(color: color, art: art),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: SizedBox(
                            width: h * 0.93 * kBottleAspect,
                            height: h * 0.93,
                            child: CustomPaint(
                              painter: BottlePainter(
                                shape: shape,
                                fraction: fraction,
                                color: color,
                                wavePhase: 0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: AppTokens.spacingSm),
              Text(
                name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: text.headlineSmall?.copyWith(color: AppTokens.ink),
              ),
              Text(
                brand,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.bodyMedium?.copyWith(color: AppTokens.inkMuted),
              ),
              const SizedBox(height: AppTokens.spacing12),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: AppTokens.spacingSm,
                runSpacing: AppTokens.spacingXs,
                children: [
                  for (final a in accords.take(kShareAccordLimit))
                    _Pill(label: a),
                  _Pill(label: 'Sisa ${percent.round()}%', strong: true),
                ],
              ),
              const SizedBox(height: AppTokens.spacing12),
              Text(
                'Parfumku',
                textAlign: TextAlign.center,
                style: text.labelMedium?.copyWith(color: AppTokens.inkMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, this.strong = false});

  final String label;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: strong ? AppTokens.ink : AppTokens.surface,
        borderRadius: BorderRadius.circular(AppTokens.radiusPill),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTokens.spacing12,
          vertical: AppTokens.spacingXs + 1,
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: strong ? AppTokens.onBrand : AppTokens.ink,
          ),
        ),
      ),
    );
  }
}
