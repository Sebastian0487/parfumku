import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/glow_card.dart';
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
    if (kIsWeb) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Foto profil belum tersedia di versi web.')),
      );
      return;
    }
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
        padding: const EdgeInsets.all(AppTokens.gutter),
        children: [
          Center(
            child: GestureDetector(
              onTap: () => _pickPhoto(context, ref),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppTokens.gBrand,
                ),
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.colors.surface,
                  ),
                  child: const ProfileAvatar(radius: 48),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppTokens.spacingSm),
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
                Icon(
                  Icons.account_circle_outlined,
                  color: context.colors.inkMuted,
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
          _MenuTile(
            icon: Icons.tune,
            gradient: AppTokens.gBrandDeep,
            title: 'Preferensi Beranda',
            subtitle: 'Parfum dan bentuk botol yang tampil',
            onTap: () => context.push('/preferensi'),
          ),
          const SizedBox(height: AppTokens.spacing12),
          _MenuTile(
            icon: Icons.settings_outlined,
            gradient: AppTokens.gLeaf,
            title: 'Pengaturan & cadangan data',
            subtitle: 'Asal merek favorit, pengingat, ekspor/impor',
            onTap: () => context.push('/pengaturan'),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.gradient,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Gradient gradient;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return GlowCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppTokens.spacing12),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(AppTokens.radiusMd),
            ),
            child: Icon(icon, color: AppTokens.onBrand),
          ),
          const SizedBox(width: AppTokens.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: text.titleSmall),
                Text(
                  subtitle,
                  style: text.bodySmall?.copyWith(color: context.colors.inkMuted),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: context.colors.inkMuted),
        ],
      ),
    );
  }
}
