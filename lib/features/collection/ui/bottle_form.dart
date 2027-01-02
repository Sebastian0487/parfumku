import 'package:flutter/material.dart';

import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../domain/collection_models.dart';

class BottleFormData {
  const BottleFormData({
    required this.sizeMl,
    required this.initialMl,
    required this.mlPerSpray,
    required this.startedAt,
    this.purchasePrice,
    this.purchaseDate,
    this.store,
    this.kind = BottleKind.full,
  });

  final BottleKind kind;
  final double sizeMl;
  final double initialMl;
  final double mlPerSpray;
  final DateTime startedAt;
  final int? purchasePrice;
  final DateTime? purchaseDate;
  final String? store;
}

const _smallSizes = [1, 2, 5, 10];

class BottleForm extends StatefulWidget {
  const BottleForm({
    super.key,
    required this.onSubmit,
    this.submitLabel = 'Simpan',
  });

  final Future<void> Function(BottleFormData data) onSubmit;
  final String submitLabel;

  @override
  State<BottleForm> createState() => _BottleFormState();
}

class _BottleFormState extends State<BottleForm> {
  final _formKey = GlobalKey<FormState>();
  final _size = TextEditingController();
  final _initial = TextEditingController();
  final _perSpray = TextEditingController(text: '0,1');
  final _price = TextEditingController();
  final _store = TextEditingController();
  DateTime _purchaseDate = DateUtils.dateOnly(DateTime.now());
  BottleKind _kind = BottleKind.full;
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [_size, _initial, _perSpray, _price, _store]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _positiveNumber(String? value, {bool optional = false}) {
    if (optional && (value ?? '').trim().isEmpty) return null;
    final parsed = parseDecimal(value ?? '');
    if (parsed == null) return 'Masukkan angka yang valid';
    if (parsed <= 0) return 'Harus lebih dari 0';
    return null;
  }

  String? _initialValidator(String? value) {
    final error = _positiveNumber(value, optional: true);
    if (error != null) return error;
    final size = parseDecimal(_size.text);
    final initial = parseDecimal(value ?? '');
    if (size != null && initial != null && initial > size) {
      return 'Sisa tidak boleh melebihi ukuran';
    }
    return null;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _purchaseDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _purchaseDate = picked);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final size = parseDecimal(_size.text)!;
    setState(() => _saving = true);
    try {
      await widget.onSubmit(
        BottleFormData(
          sizeMl: size,
          initialMl: parseDecimal(_initial.text) ?? size,
          mlPerSpray: parseDecimal(_perSpray.text)!,
          startedAt: DateTime.now(),
          purchasePrice: parseRupiah(_price.text),
          purchaseDate: _price.text.trim().isEmpty ? null : _purchaseDate,
          store: _store.text.trim().isEmpty ? null : _store.text.trim(),
          kind: _kind,
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: AppTokens.spacingMd);
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SegmentedButton<BottleKind>(
            key: const Key('kindField'),
            segments: [
              for (final k in BottleKind.values)
                ButtonSegment(value: k, label: Text(k.label)),
            ],
            selected: {_kind},
            onSelectionChanged: (s) => setState(() => _kind = s.first),
          ),
          gap,
          TextFormField(
            key: const Key('sizeField'),
            controller: _size,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: _kind == BottleKind.full
                  ? 'Ukuran botol (ml)'
                  : 'Ukuran ${_kind.label.toLowerCase()} (ml)',
            ),
            validator: _positiveNumber,
          ),
          if (_kind != BottleKind.full) ...[
            const SizedBox(height: AppTokens.spacingSm),
            Wrap(
              spacing: AppTokens.spacingSm,
              children: [
                for (final ml in _smallSizes)
                  ActionChip(
                    label: Text('$ml ml'),
                    onPressed: () => setState(() => _size.text = '$ml'),
                  ),
              ],
            ),
          ],
          gap,
          TextFormField(
            key: const Key('initialField'),
            controller: _initial,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Sisa saat ini (ml)',
              helperText: 'Kosongkan bila botol masih penuh',
            ),
            validator: _initialValidator,
          ),
          gap,
          TextFormField(
            key: const Key('mlPerSprayField'),
            controller: _perSpray,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'ml per semprot',
              helperText: 'Rata-rata 0,1 ml; bisa dikalibrasi nanti',
            ),
            validator: _positiveNumber,
          ),
          gap,
          TextFormField(
            key: const Key('priceField'),
            controller: _price,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Harga beli (Rp, opsional)',
            ),
          ),
          gap,
          OutlinedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.event_outlined),
            label: Text('Tanggal beli: ${formatDate(_purchaseDate)}'),
          ),
          gap,
          TextFormField(
            key: const Key('storeField'),
            controller: _store,
            decoration: const InputDecoration(
              labelText: 'Toko / sumber (opsional)',
            ),
          ),
          const SizedBox(height: AppTokens.spacingLg),
          FilledButton(
            key: const Key('saveBottleButton'),
            onPressed: _saving ? null : _submit,
            child: Text(widget.submitLabel),
          ),
        ],
      ),
    );
  }
}
