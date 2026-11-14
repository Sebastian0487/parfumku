import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../domain/try_item.dart';

Future<void> showVerdictSheet(
  BuildContext context,
  TryItem item,
  String title,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _VerdictSheet(item: item, title: title),
  );
}

class _VerdictSheet extends ConsumerStatefulWidget {
  const _VerdictSheet({required this.item, required this.title});

  final TryItem item;
  final String title;

  @override
  ConsumerState<_VerdictSheet> createState() => _VerdictSheetState();
}

class _VerdictSheetState extends ConsumerState<_VerdictSheet> {
  late TryVerdict? _verdict = widget.item.verdict;
  late final _note = TextEditingController(text: widget.item.note);

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final note = _note.text.trim();
    await ref
        .read(tryRepositoryProvider)
        .setVerdict(widget.item.id, _verdict, note: note.isEmpty ? null : note);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppTokens.spacingMd,
        right: AppTokens.spacingMd,
        top: AppTokens.spacingMd,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppTokens.spacingMd,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(widget.title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppTokens.spacingSm),
          const Text('Bagaimana wanginya setelah kamu cium?'),
          const SizedBox(height: AppTokens.spacingSm),
          Wrap(
            spacing: AppTokens.spacingSm,
            children: [
              ChoiceChip(
                label: const Text('Belum dicoba'),
                selected: _verdict == null,
                onSelected: (_) => setState(() => _verdict = null),
              ),
              for (final v in TryVerdict.values)
                ChoiceChip(
                  avatar: Icon(v.icon, size: 18),
                  label: Text(v.label),
                  selected: _verdict == v,
                  onSelected: (_) => setState(() => _verdict = v),
                ),
            ],
          ),
          const SizedBox(height: AppTokens.spacingMd),
          TextField(
            key: const Key('verdictNoteField'),
            controller: _note,
            decoration: const InputDecoration(
              labelText: 'Catatan (opsional)',
              hintText: 'mis. terlalu manis, mirip Sauvage tapi lebih lembut',
            ),
          ),
          const SizedBox(height: AppTokens.spacingLg),
          FilledButton(onPressed: _save, child: const Text('Simpan')),
        ],
      ),
    );
  }
}
