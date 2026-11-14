import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';
import '../domain/vertical_name.dart';

class VerticalName extends StatelessWidget {
  const VerticalName(this.name, {super.key, this.brand});

  final String name;
  final String? brand;

  @override
  Widget build(BuildContext context) {
    final columns = verticalNameColumns(name);
    final text = Theme.of(context).textTheme;
    return Semantics(
      label: name,
      excludeSemantics: true,
      child: RotatedBox(
        quarterTurns: 3,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final c in columns)
              Text(
                c,
                maxLines: 1,
                softWrap: false,
                style: text.displaySmall?.copyWith(
                  height: 1.0,
                  color: AppTokens.ink,
                ),
              ),
            if (brand != null)
              Padding(
                padding: const EdgeInsets.only(top: AppTokens.spacingXs),
                child: Text(
                  brand!,
                  style: text.bodyMedium?.copyWith(color: AppTokens.inkMuted),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
