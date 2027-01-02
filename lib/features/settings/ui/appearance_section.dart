import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/widgets/section_header.dart';
import 'theme_mode_provider.dart';

const _labels = {
  ThemeMode.system: 'Ikuti sistem',
  ThemeMode.light: 'Terang',
  ThemeMode.dark: 'Gelap',
};

class AppearanceSection extends ConsumerWidget {
  const AppearanceSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider).value ?? ThemeMode.system;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader('Tampilan'),
        SegmentedButton<ThemeMode>(
          showSelectedIcon: false,
          segments: [
            for (final m in ThemeMode.values)
              ButtonSegment(value: m, label: Text(_labels[m]!)),
          ],
          selected: {mode},
          onSelectionChanged: (s) =>
              ref.read(settingsRepositoryProvider).setThemeMode(s.first),
        ),
      ],
    );
  }
}
