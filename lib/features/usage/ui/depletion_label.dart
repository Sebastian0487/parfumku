import 'package:flutter/material.dart';

import '../../../core/format/formatters.dart';
import '../domain/depletion.dart';

String describeDepletion(DepletionEstimate? estimate) {
  if (estimate == null) return 'Belum bisa diperkirakan';
  final main = estimate.daysLeft >= 60
      ? '±${(estimate.daysLeft / 30).round()} bulan lagi (${formatMonthYear(estimate.date)})'
      : '±${estimate.daysLeft} hari lagi (${formatDate(estimate.date)})';
  return estimate.rough ? '$main · perkiraan kasar' : main;
}

class DepletionLabel extends StatelessWidget {
  const DepletionLabel(this.estimate, {super.key});

  final DepletionEstimate? estimate;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.hourglass_bottom, size: 18),
        const SizedBox(width: 4),
        Expanded(child: Text('Habis: ${describeDepletion(estimate)}')),
      ],
    );
  }
}
