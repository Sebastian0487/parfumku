import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_tokens.dart';
import 'bottle_form.dart';

/// Lembar tambah botol untuk parfum yang sudah ada. [onAdded] dipanggil setelah
/// tersimpan, sebelum lembar ditutup.
Future<void> showAddBottleSheet(
  BuildContext context,
  WidgetRef ref,
  int perfumeId, {
  Future<void> Function()? onAdded,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(
        left: AppTokens.gutter,
        right: AppTokens.gutter,
        top: AppTokens.spacingSm,
        bottom:
            MediaQuery.of(sheetContext).viewInsets.bottom + AppTokens.gutter,
      ),
      child: SingleChildScrollView(
        child: BottleForm(
          submitLabel: 'Tambah botol',
          onSubmit: (data) async {
            await ref
                .read(collectionRepositoryProvider)
                .addBottle(
                  perfumeId: perfumeId,
                  sizeMl: data.sizeMl,
                  initialMl: data.initialMl,
                  mlPerSpray: data.mlPerSpray,
                  startedAt: data.startedAt,
                  purchasePrice: data.purchasePrice,
                  purchaseDate: data.purchaseDate,
                  store: data.store,
                  kind: data.kind,
                );
            await onAdded?.call();
            if (sheetContext.mounted) Navigator.of(sheetContext).pop();
          },
        ),
      ),
    ),
  );
}
