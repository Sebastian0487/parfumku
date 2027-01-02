import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/domain/scent.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glow_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../backup/data/backup_service.dart';
import '../../insights/ui/insights_providers.dart';
import '../../recommendation/ui/recommendation_providers.dart';
import '../../reminder/ui/reminder_settings.dart';
import '../data/settings_repository.dart';
import 'appearance_section.dart';

const kIdleMonthOptions = [3, 6, 9, 12];

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  void _snack(BuildContext context, String message) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message)));

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final json = await BackupService(
      ref.read(appDatabaseProvider),
    ).exportJson();
    final stamp = DateFormat('yyyyMMdd').format(DateTime.now());
    if (kIsWeb) {
      final name = 'parfum-cadangan-$stamp.json';
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              utf8.encode(json),
              mimeType: 'application/json',
              name: name,
            ),
          ],
          fileNameOverrides: [name],
          text: 'Cadangan Parfumku $stamp',
        ),
      );
      return;
    }
    final dir = await getTemporaryDirectory();
    final file = File(p.join(dir.path, 'parfum-cadangan-$stamp.json'));
    await file.writeAsString(json, flush: true);
    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path)], text: 'Cadangan Parfumku $stamp'),
    );
  }

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    final picked = await FilePicker.pickFiles(
      dialogTitle: 'Pilih file cadangan',
    );
    if (picked.isEmpty || !context.mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Ganti data sekarang?'),
        content: const Text(
          'Semua data di HP ini akan diganti dengan isi cadangan. Tindakan ini tidak bisa dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppTokens.danger),
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Ganti data'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      final json = await picked.first.xFile.readAsString();
      await BackupService(ref.read(appDatabaseProvider)).importJson(json);
      if (context.mounted) _snack(context, 'Cadangan berhasil dipulihkan.');
    } on BackupFormatException catch (e) {
      if (context.mounted) _snack(context, e.message);
    } on FileSystemException {
      if (context.mounted) _snack(context, 'File tidak bisa dibaca.');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites =
        ref.watch(favoriteGroupsProvider).value ?? kDefaultFavoriteGroups;
    final idleMonths =
        ref.watch(idleMonthsProvider).value ?? kDefaultIdleMonths;
    final settings = ref.read(settingsRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.gutter),
        children: [
          const AppearanceSection(),
          const SectionHeader('Asal merek yang diutamakan di rekomendasi'),
          Wrap(
            spacing: AppTokens.spacingSm,
            runSpacing: AppTokens.spacingSm,
            children: [
              for (final g in BrandGroup.values)
                FilterChip(
                  label: Text(g.label),
                  selected: favorites.contains(g),
                  onSelected: (on) => settings.setFavoriteGroups(
                    on ? {...favorites, g} : ({...favorites}..remove(g)),
                  ),
                ),
            ],
          ),
          const SectionHeader('Ingatkan botol yang lama tidak dipakai setelah'),
          Wrap(
            spacing: AppTokens.spacingSm,
            runSpacing: AppTokens.spacingSm,
            children: [
              for (final m in kIdleMonthOptions)
                ChoiceChip(
                  label: Text('$m bulan'),
                  selected: idleMonths == m,
                  onSelected: (_) => settings.setIdleMonths(m),
                ),
            ],
          ),
          const ReminderSettings(),
          const SectionHeader('Cadangan data'),
          GlowCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Data hanya tersimpan di HP ini. Ekspor cadangan secara rutin, '
                  'lalu simpan ke Google Drive atau kirim ke diri sendiri.',
                ),
                const SizedBox(height: AppTokens.spacingMd),
                FilledButton.icon(
                  onPressed: () => _export(context, ref),
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Ekspor cadangan'),
                ),
                const SizedBox(height: AppTokens.spacingSm),
                OutlinedButton.icon(
                  onPressed: () => _import(context, ref),
                  icon: const Icon(Icons.download),
                  label: const Text('Impor cadangan'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
