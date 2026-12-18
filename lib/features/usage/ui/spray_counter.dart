import 'package:flutter/material.dart';

import '../../../core/format/formatters.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glow_button.dart';
import '../../../core/widgets/round_icon_button.dart';
import '../domain/usage_math.dart';

class SprayCounter extends StatefulWidget {
  const SprayCounter({
    super.key,
    required this.mlPerSpray,
    required this.earliest,
    required this.onSave,
  });

  final double mlPerSpray;
  final DateTime earliest;
  final Future<void> Function(int sprays, DateTime at) onSave;

  @override
  State<SprayCounter> createState() => _SprayCounterState();
}

class _SprayCounterState extends State<SprayCounter> {
  int _count = 0;
  DateTime? _at;
  bool _saving = false;

  Future<void> _pickTime() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _at ?? now,
      firstDate: widget.earliest.isAfter(now) ? now : widget.earliest,
      lastDate: now,
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_at ?? now),
    );
    if (time == null) return;
    setState(
      () => _at = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      ),
    );
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await widget.onSave(_count, _at ?? DateTime.now());
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ml = spraysToMl(_count, widget.mlPerSpray);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$_count semprot ≈ ${formatMlPerSpray(ml)}',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppTokens.spacingMd),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RoundIconButton(
              key: const Key('minusButton'),
              tooltip: 'Kurangi',
              onPressed: _count == 0 ? null : () => setState(() => _count--),
              icon: const Icon(Icons.remove),
            ),
            const SizedBox(width: AppTokens.spacingLg),
            GlowButton(
              key: const Key('sprayButton'),
              variant: GlowButtonVariant.tangerine,
              circle: true,
              size: AppTokens.sprayButtonSize,
              semanticLabel: 'Tambah satu semprot',
              onPressed: () => setState(() => _count++),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.water_drop_outlined, size: 36),
                  Text('Semprot'),
                ],
              ),
            ),
            const SizedBox(width: AppTokens.spacingLg + AppTokens.sizeTouch),
          ],
        ),
        const SizedBox(height: AppTokens.spacingMd),
        TextButton.icon(
          onPressed: _pickTime,
          icon: const Icon(Icons.schedule),
          label: Text(
            _at == null ? 'Waktu: sekarang' : 'Waktu: ${formatDate(_at!)}',
          ),
        ),
        const SizedBox(height: AppTokens.spacingSm),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: _count == 0 || _saving ? null : _save,
            child: const Text('Simpan'),
          ),
        ),
      ],
    );
  }
}
