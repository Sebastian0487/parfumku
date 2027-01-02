import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';

enum GlowButtonVariant { brand, tangerine, soft, glass }

class GlowButton extends StatefulWidget {
  const GlowButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.onLongPress,
    this.variant = GlowButtonVariant.brand,
    this.circle = false,
    this.size,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final GlowButtonVariant variant;
  final bool circle;
  final double? size;
  final String? semanticLabel;

  @override
  State<GlowButton> createState() => _GlowButtonState();
}

class _GlowButtonState extends State<GlowButton> {
  bool _down = false;

  bool get _enabled => widget.onPressed != null;

  void _set(bool down) {
    if (_enabled && _down != down) setState(() => _down = down);
  }

  Gradient? get _gradient => switch (widget.variant) {
    GlowButtonVariant.brand => AppTokens.gBrandDeep,
    GlowButtonVariant.tangerine => AppTokens.gTangerine,
    _ => null,
  };

  Color _face(AppColors c) => switch (widget.variant) {
    GlowButtonVariant.glass => c.surface,
    _ => c.surfaceTint,
  };

  Color _foreground(AppColors c) => switch (widget.variant) {
    GlowButtonVariant.brand => AppTokens.onBrand,
    GlowButtonVariant.tangerine => AppTokens.ink,
    GlowButtonVariant.soft => c.brandText,
    GlowButtonVariant.glass => c.leafText,
  };

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final colors = context.colors;
    final foreground = _enabled ? _foreground(colors) : colors.inkFaint;

    return Semantics(
      button: true,
      enabled: _enabled,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _set(true),
        onTapUp: (_) => _set(false),
        onTapCancel: () => _set(false),
        onTap: _enabled
            ? () {
                HapticFeedback.lightImpact();
                widget.onPressed!();
              }
            : null,
        onLongPress: _enabled && widget.onLongPress != null
            ? () {
                _set(false);
                HapticFeedback.mediumImpact();
                widget.onLongPress!();
              }
            : null,
        child: AnimatedContainer(
          duration: reduce ? Duration.zero : AppTokens.durMicro,
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _down ? 2 : 0, 0),
          width: widget.size,
          height: widget.size,
          constraints: widget.size == null
              ? const BoxConstraints(
                  minHeight: AppTokens.sizeButton,
                  minWidth: AppTokens.sizeButton,
                )
              : null,
          padding: widget.size == null
              ? const EdgeInsets.symmetric(horizontal: AppTokens.spacingLg)
              : EdgeInsets.zero,
          decoration: BoxDecoration(
            color: _enabled && _gradient != null ? null : _face(colors),
            gradient: _enabled ? _gradient : null,
            shape: widget.circle ? BoxShape.circle : BoxShape.rectangle,
            borderRadius: widget.circle
                ? null
                : BorderRadius.circular(AppTokens.radiusPill),
          ),
          // Align (not Container.alignment) so a loose parent such as the
          // Scaffold FAB slot gets a shrink-wrapped button, not a full-screen one.
          child: Align(
            widthFactor: 1,
            heightFactor: 1,
            child: DefaultTextStyle.merge(
              style: TextStyle(
                color: foreground,
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
              child: IconTheme.merge(
                data: IconThemeData(color: foreground),
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
