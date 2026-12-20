import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Tombol ikon LGDS: lingkaran putih 42px dengan garis rambut, area sentuh 44px.
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final Widget icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: AppTokens.sizeTouch,
      child: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppTokens.surface,
            shape: BoxShape.circle,
            border: Border.all(color: AppTokens.line),
          ),
          child: IconButton(
            tooltip: tooltip,
            icon: icon,
            onPressed: onPressed,
            style: IconButton.styleFrom(
              fixedSize: const Size.square(42),
              minimumSize: const Size.square(42),
              padding: EdgeInsets.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        ),
      ),
    );
  }
}
