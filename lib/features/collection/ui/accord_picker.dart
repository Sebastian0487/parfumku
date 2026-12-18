import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';

const kMaxAccords = 5;

class AccordPicker extends StatelessWidget {
  const AccordPicker({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  final List<String> options;
  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  void _toggle(String accord) {
    final next = [...selected];
    if (next.contains(accord)) {
      next.remove(accord);
    } else if (next.length < kMaxAccords) {
      next.add(accord);
    }
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppTokens.spacingSm,
      runSpacing: AppTokens.spacingSm,
      children: [
        for (final accord in options)
          FilterChip(
            label: Text(accord),
            avatar: selected.contains(accord)
                ? CircleAvatar(
                    backgroundColor: AppTokens.onBrand,
                    foregroundColor: AppTokens.brandDeep,
                    child: Text('${selected.indexOf(accord) + 1}'),
                  )
                : null,
            showCheckmark: false,
            selected: selected.contains(accord),
            onSelected: (_) => _toggle(accord),
          ),
      ],
    );
  }
}
