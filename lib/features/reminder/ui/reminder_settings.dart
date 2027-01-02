import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/widgets/glow_card.dart';
import '../../../core/widgets/section_header.dart';
import '../domain/reminder_planner.dart';
import 'reminder_providers.dart';

/// Kartu pengaturan pengingat harian; tidak tampil di platform tanpa dukungan.
class ReminderSettings extends ConsumerWidget {
  const ReminderSettings({super.key});

  Future<void> _toggle(BuildContext context, WidgetRef ref, bool on) async {
    final repo = ref.read(settingsRepositoryProvider);
    if (!on) {
      await repo.setReminderEnabled(false);
      return;
    }
    final granted = await ref
        .read(reminderSchedulerProvider)
        .requestPermission();
    if (!granted) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Izin notifikasi ditolak. Aktifkan lewat pengaturan Android.',
            ),
          ),
        );
      }
      return;
    }
    await repo.setReminderEnabled(true);
  }

  Future<void> _pickTime(
    BuildContext context,
    WidgetRef ref,
    ReminderTime current,
  ) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current.hour, minute: current.minute),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (picked == null) return;
    await ref
        .read(settingsRepositoryProvider)
        .setReminderTime(ReminderTime(picked.hour, picked.minute));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(reminderSchedulerProvider).supported) {
      return const SizedBox.shrink();
    }
    final enabled = ref.watch(reminderEnabledProvider).value ?? false;
    final time =
        ref.watch(reminderTimeProvider).value ?? ReminderTime.defaultTime;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader('Pengingat harian'),
        GlowCard(
          child: Column(
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Ingatkan parfum tiap hari'),
                subtitle: const Text(
                  'Notifikasi berisi saran parfum dari kartu "Hari ini".',
                ),
                value: enabled,
                onChanged: (on) => _toggle(context, ref, on),
              ),
              if (enabled)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.schedule),
                  title: const Text('Jam pengingat'),
                  trailing: Text(
                    time.toStorage().replaceFirst(':', '.'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  onTap: () => _pickTime(context, ref, time),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
