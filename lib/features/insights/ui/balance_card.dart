import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/format/formatters.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../domain/accord_balance.dart';

String describeSurplus(AccordSurplus s) =>
    'Koleksi ${s.accord} Anda menumpuk (${s.bottleCount} botol, rata-rata sisa '
    '${formatPercent(s.avgRemainingFraction)}). Habiskan dulu, atau coba aroma lain '
    'seperti: ${s.suggestedAccords.join(', ')}.';

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key, required this.surplus});

  final AccordSurplus surplus;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.push('/profil-aroma'),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: context.colors.surfaceTint,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.balance_outlined,
              size: 20,
              color: context.colors.brandText,
            ),
          ),
          const SizedBox(width: AppTokens.spacing12),
          Expanded(child: Text(describeSurplus(surplus))),
        ],
      ),
    );
  }
}
