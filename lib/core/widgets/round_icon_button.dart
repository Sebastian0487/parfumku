import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Tombol ikon LGDS: lingkaran putih 42px dengan shadow-soft, area sentuh 44px.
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
          decoration: const BoxDecoration(
            color: AppTokens.surface,
            shape: BoxShape.circle,
            boxShadow: AppTokens.shadowSoft,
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
