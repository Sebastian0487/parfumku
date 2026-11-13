import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/format/formatters.dart';
import '../../collection/domain/collection_models.dart';

Future<void> showCalibrateDialog(
  BuildContext context,
  WidgetRef ref,
  BottleSnapshot bottle,
) async {
  final controller = TextEditingController();
  final measured = await showDialog<double>(
    context: context,
    builder: (c) {
      String? error;
      return StatefulBuilder(
        builder: (c, setState) => AlertDialog(
          title: const Text('Kalibrasi sisa'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Perkiraan sekarang ${formatMl(bottle.remainingMl)}. '
                'Lihat botolnya, lalu isi sisa sebenarnya.',
              ),
              TextField(
                controller: controller,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Sisa sekarang kira-kira (ml)',
                  errorText: error,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                final v = parseDecimal(controller.text);
                if (v == null || v < 0 || v > bottle.sizeMl) {
                  setState(
                    () => error = 'Isi angka 0 – ${formatMl(bottle.sizeMl)}',
                  );
                  return;
                }
                Navigator.pop(c, v);
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      );
    },
  );
  controller.dispose();
  if (measured == null) return;
  await ref.read(usageRepositoryProvider).calibrate(bottle.bottleId, measured);
}
