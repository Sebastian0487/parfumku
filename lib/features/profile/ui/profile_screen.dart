import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/section_header.dart';
import 'profile_avatar.dart';
import 'profile_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _editName(
    BuildContext context,
    WidgetRef ref,
    String current,
  ) async {
    // Not disposed: the field still reads it during the dialog's exit animation.
    final controller = TextEditingController(text: current);
    final name = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Nama kamu'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Nama'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, controller.text),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    if (name != null) {
      await ref.read(settingsRepositoryProvider).setProfileName(name);
    }
  }

  Future<void> _pickPhoto(BuildContext context, WidgetRef ref) async {
    try {
      final picked = await FilePicker.pickFiles(
        dialogTitle: 'Pilih foto profil',
        type: FileType.image,
      );
      if (picked.isEmpty) return;
      final dir = await getApplicationSupportDirectory();
      final source = picked.first.xFile;
      final ext = p.extension(source.name).isEmpty
          ? '.jpg'
          : p.extension(source.name);
      final target = File(p.join(dir.path, 'profile_photo$ext'));
      await target.writeAsBytes(await source.readAsBytes(), flush: true);
      await FileImage(target).evict();
      await ref
          .read(settingsRepositoryProvider)
          .setProfilePhotoPath(target.path);
    } on Object catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Foto tidak bisa dipakai: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(profileNameProvider).value ?? '';
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spacingMd),
        children: [
          Center(
            child: GestureDetector(
              onTap: () => _pickPhoto(context, ref),
              child: const ProfileAvatar(radius: 48),
            ),
          ),
          TextButton(
            onPressed: () => _pickPhoto(context, ref),
            child: const Text('Ganti foto'),
          ),
          Center(child: Text(name, style: text.headlineMedium)),
          TextButton(
            onPressed: () => _editName(context, ref, name),
            child: const Text('Ubah nama'),
          ),
          const SectionHeader('Akun'),
          AppCard(
            child: Row(
              children: [
                const Icon(
                  Icons.account_circle_outlined,
                  color: AppTokens.inkMuted,
                ),
                const SizedBox(width: AppTokens.spacingSm),
                const Expanded(
                  child: Text('Masuk dengan Google untuk sinkron antar-HP'),
                ),
                OutlinedButton(
                  onPressed: null,
                  child: const Text('Segera hadir'),
                ),
              ],
            ),
          ),
          const SectionHeader('Lainnya'),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.tune),
            title: const Text('Preferensi Beranda'),
            subtitle: const Text('Parfum dan bentuk botol yang tampil'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/preferensi'),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Pengaturan & cadangan data'),
            subtitle: const Text('Asal merek favorit, pengingat, ekspor/impor'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/pengaturan'),
          ),
        ],
      ),
    );
  }
}
