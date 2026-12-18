import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../../collection/domain/collection_models.dart';
import 'finance_providers.dart';

Future<void> showSellBottleSheet(BuildContext context, BottleSnapshot bottle) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _SellSheet(bottle: bottle),
  );
}

class _SellSheet extends ConsumerStatefulWidget {
  const _SellSheet({required this.bottle});

  final BottleSnapshot bottle;

  @override
  ConsumerState<_SellSheet> createState() => _SellSheetState();
}

class _SellSheetState extends ConsumerState<_SellSheet> {
  final _price = TextEditingController();
  final _note = TextEditingController();
  DateTime _soldAt = DateUtils.dateOnly(DateTime.now());
  String? _error;

  @override
  void dispose() {
    _price.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final price = parseRupiah(_price.text);
    if (price == null) {
      setState(() => _error = 'Isi harga jual');
      return;
    }
    await ref
        .read(financeRepositoryProvider)
        .sellBottle(
          widget.bottle.bottleId,
          price: price,
          soldAt: _soldAt,
          note: _note.text.trim().isEmpty ? null : _note.text.trim(),
        );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.bottle;
    return Padding(
      padding: EdgeInsets.only(
        left: AppTokens.gutter,
        right: AppTokens.gutter,
        top: AppTokens.spacingSm,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppTokens.gutter,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Jual ${b.label}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text(
            'Sisa saat dijual: ${formatMl(b.remainingMl)} dari ${formatMl(b.sizeMl)}',
          ),
          const SizedBox(height: AppTokens.spacingMd),
          TextField(
            controller: _price,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Harga jual (Rp)',
              errorText: _error,
            ),
          ),
          const SizedBox(height: AppTokens.spacingMd),
          OutlinedButton.icon(
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _soldAt,
                firstDate: b.startedAt,
                lastDate: DateTime.now(),
              );
              if (picked != null) setState(() => _soldAt = picked);
            },
            icon: const Icon(Icons.event_outlined),
            label: Text('Tanggal jual: ${formatDate(_soldAt)}'),
          ),
          const SizedBox(height: AppTokens.spacingMd),
          TextField(
            controller: _note,
            decoration: const InputDecoration(labelText: 'Catatan (opsional)'),
          ),
          const SizedBox(height: AppTokens.spacingLg),
          FilledButton(onPressed: _save, child: const Text('Simpan penjualan')),
        ],
      ),
    );
  }
}
