import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';
import '../domain/bottle_shape.dart';
import 'bottle_painter.dart';

const kBottleAspect = 0.54;

class AnimatedBottle extends StatefulWidget {
  const AnimatedBottle({
    super.key,
    required this.shape,
    required this.fraction,
    required this.color,
    this.height = AppTokens.heroBottleHeight,
    this.showPercent = true,
  });

  final BottleShape shape;
  final double fraction;
  final Color color;
  final double height;
  final bool showPercent;

  @override
  State<AnimatedBottle> createState() => _AnimatedBottleState();
}

class _AnimatedBottleState extends State<AnimatedBottle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _wave = AnimationController(
    vsync: this,
    duration: AppTokens.durWave,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduce) {
      _wave.stop();
    } else if (!_wave.isAnimating) {
      _wave.repeat();
    }
  }

  @override
  void dispose() {
    _wave.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final target = widget.fraction.isNaN
        ? 0.0
        : widget.fraction.clamp(0.0, 1.0);
    final percent = (target * 100).round();
    final width = widget.height * kBottleAspect;

    return Semantics(
      label: 'Sisa $percent persen',
      child: SizedBox(
        width: width,
        height: widget.height,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: target),
          duration: reduce ? Duration.zero : AppTokens.durLiquid,
          curve: Curves.easeOutCubic,
          builder: (context, value, _) => AnimatedBuilder(
            animation: _wave,
            builder: (context, _) => RepaintBoundary(
              child: CustomPaint(
                painter: BottlePainter(
                  shape: widget.shape,
                  fraction: value,
                  color: widget.color,
                  wavePhase: _wave.value * 2 * pi,
                ),
                child: !widget.showPercent
                    ? null
                    : Align(
                        alignment: const Alignment(0, 0.25),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppTokens.spacingSm + 2,
                            vertical: AppTokens.spacingXs,
                          ),
                          decoration: BoxDecoration(
                            color: AppTokens.surface,
                            borderRadius: BorderRadius.circular(999),
                            boxShadow: AppTokens.shadowBottle,
                          ),
                          child: Text(
                            '$percent%',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: AppTokens.ink,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
