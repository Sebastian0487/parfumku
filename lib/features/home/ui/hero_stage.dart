import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';

/// Soft arch "stage" behind the bottle, tinted from the liquid colour.
class HeroStage extends StatelessWidget {
  const HeroStage({super.key, required this.color, this.art});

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
