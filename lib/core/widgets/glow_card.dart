import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';

enum GlowTone { plain, brand, leaf, tangerine, berry }

/// Kartu LGDS: putih dengan garis rambut `line`, atau gradien. Tanpa bayangan.
/// Teks di atas gradien terang (leaf, tangerine, berry) memakai `ink` agar
/// lolos kontras; di atas teal gelap memakai putih.
class GlowCard extends StatelessWidget {
  const GlowCard({
    super.key,
    required this.child,
    this.onTap,
    this.tone = GlowTone.plain,
    this.radius = AppTokens.radiusLg,
    this.padding = const EdgeInsets.all(AppTokens.spacingMd),
  });

  final Widget child;
  final VoidCallback? onTap;
  final GlowTone tone;
  final double radius;
  final EdgeInsetsGeometry padding;

  Gradient? get _gradient => switch (tone) {
    GlowTone.plain => null,
    GlowTone.brand => AppTokens.gBrandDeep,
    GlowTone.leaf => AppTokens.gLeaf,
    GlowTone.tangerine => AppTokens.gTangerine,
    GlowTone.berry => AppTokens.gBerry,
  };

  Color _foreground(AppColors c) => switch (tone) {
    GlowTone.brand => AppTokens.onBrand,
    GlowTone.plain => c.ink,
    _ => AppTokens.ink,
  };

  @override
  Widget build(BuildContext context) {
    final shape = BorderRadius.circular(radius);
    final colors = context.colors;
    final foreground = _foreground(colors);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _gradient == null ? colors.surface : null,
        gradient: _gradient,
        borderRadius: shape,
        border: _gradient == null ? Border.all(color: colors.line) : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: padding,
            child: DefaultTextStyle.merge(
              style: TextStyle(color: foreground),
              child: IconTheme.merge(
                data: IconThemeData(color: foreground),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
