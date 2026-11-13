import 'package:flutter/material.dart';

import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../domain/scent_dna.dart';
import 'dna_wheel.dart';

class DnaCard extends StatelessWidget {
  const DnaCard({
    super.key,
    required this.dna,
    this.compact = false,
    this.onTap,
  });

  final ScentDna dna;
  final bool compact;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = sliceColors(dna.slices);
    final sentence = Text(
      dna.sentence,
      style: compact ? text.bodyMedium : text.titleMedium,
      textAlign: compact ? TextAlign.start : TextAlign.center,
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spacingLg),
          child: compact
              ? Row(
                  children: [
                    DnaWheel(slices: dna.slices, size: 72),
                    const SizedBox(width: AppTokens.spacingMd),
                    Expanded(child: sentence),
                  ],
                )
              : Column(
                  children: [
                    Text('DNA Aroma', style: text.labelLarge),
                    const SizedBox(height: AppTokens.spacingMd),
                    DnaWheel(slices: dna.slices),
                    const SizedBox(height: AppTokens.spacingLg),
                    sentence,
                    const SizedBox(height: AppTokens.spacingMd),
                    Wrap(
                      spacing: AppTokens.spacingMd,
                      runSpacing: AppTokens.spacingSm,
                      alignment: WrapAlignment.center,
                      children: [
                        for (var i = 0; i < dna.slices.length; i++)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircleAvatar(
                                radius: 6,
                                backgroundColor: colors[i],
                              ),
                              const SizedBox(width: AppTokens.spacingXs),
                              Text(
                                '${dna.slices[i].accord} · '
                                '${formatPercent(dna.slices[i].share)}',
                              ),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
