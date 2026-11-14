import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_tokens.dart';

class PressButton extends StatefulWidget {
  const PressButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.onLongPress,
    this.primary = true,
    this.circle = false,
    this.size,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final bool primary;
  final bool circle;
  final double? size;
  final String? semanticLabel;

  @override
  State<PressButton> createState() => _PressButtonState();
}

class _PressButtonState extends State<PressButton> {
  bool _down = false;

  bool get _enabled => widget.onPressed != null;

  void _set(bool down) {
    if (_enabled && _down != down) setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) {
    final face = !_enabled
        ? AppTokens.paper2
        : (widget.primary ? AppTokens.pear : AppTokens.card);
    final edgeColor = !_enabled
        ? AppTokens.rule
        : (widget.primary ? AppTokens.pearDeep : AppTokens.edge);
    final edge = _down ? AppTokens.pressEdgeDown : AppTokens.pressEdge;
    final shape = widget.circle
        ? const CircleBorder()
        : RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusStock),
          );
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    return Semantics(
      button: true,
      enabled: _enabled,
      label: widget.semanticLabel,
      child: GestureDetector(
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
          transform: Matrix4.translationValues(0, _down ? 4 : 0, 0),
          width: widget.size,
          height: widget.size,
          constraints: widget.size == null
              ? const BoxConstraints(minHeight: 52, minWidth: 52)
              : null,
          padding: widget.size == null
              ? const EdgeInsets.symmetric(horizontal: AppTokens.spacingLg)
              : EdgeInsets.zero,
          decoration: ShapeDecoration(
            color: face,
            shape: shape,
            shadows: [BoxShadow(color: edgeColor, offset: Offset(0, edge))],
          ),
          alignment: Alignment.center,
          child: DefaultTextStyle.merge(
            style: const TextStyle(
              color: AppTokens.ink,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
            child: IconTheme.merge(
              data: const IconThemeData(color: AppTokens.ink),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
