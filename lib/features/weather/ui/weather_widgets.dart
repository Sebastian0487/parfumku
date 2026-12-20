import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_tokens.dart';
import '../domain/weather_models.dart';
import 'weather_providers.dart';

String _failureMessage(EnableResult r) => switch (r) {
  EnableResult.serviceOff =>
    'Layanan lokasi mati; nyalakan di pengaturan perangkat',
  EnableResult.denied => 'Izin lokasi ditolak',
  EnableResult.deniedForever =>
    'Izin lokasi ditolak permanen; ubah di pengaturan aplikasi',
  EnableResult.timeout =>
    'Lokasi belum terdeteksi. Di emulator, atur lokasi lewat Extended '
        'controls > Location lalu coba lagi',
  EnableResult.unavailable =>
    'Komponen lokasi belum terpasang; hentikan lalu jalankan ulang '
        'aplikasi (bukan hot restart)',
  _ => 'Lokasi belum bisa dibaca; coba lagi',
};

IconData _iconOf(WeatherProfile p) => switch (p) {
  WeatherProfile.hujan => Icons.umbrella_outlined,
  WeatherProfile.panas => Icons.thermostat,
  WeatherProfile.cerah => Icons.wb_sunny_outlined,
  WeatherProfile.mendung => Icons.cloud_outlined,
};

void _showFailure(BuildContext context, EnableResult r) {
  if (r == EnableResult.ok) return;
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(_failureMessage(r))));
}

/// Ajakan menyalakan cuaca; tersembunyi bila sudah menyala atau belum dimuat.
class WeatherEnableTile extends ConsumerWidget {
  const WeatherEnableTile({super.key});

  Future<void> _ask(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sesuaikan dengan cuaca'),
        content: const Text(
          'Lokasi kasar perangkat dipakai sekali untuk mengambil prakiraan '
          'cuaca dari Open-Meteo. Hanya koordinat kasar yang dikirim; '
          'koleksimu tidak. Bisa dimatikan kapan saja.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Nyalakan'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final result = await ref.read(weatherControllerProvider.notifier).enable();
    if (context.mounted) _showFailure(context, result);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(weatherControllerProvider).value;
    if (state == null || state.enabled) return const SizedBox.shrink();
    return Align(
      alignment: Alignment.centerLeft,
      child: TextButton.icon(
        onPressed: () => _ask(context, ref),
        icon: const Icon(Icons.wb_cloudy_outlined, size: 18),
        label: const Text('Sesuaikan dengan cuaca'),
      ),
    );
  }
}

class WeatherSummaryHeader extends ConsumerWidget {
  const WeatherSummaryHeader({super.key, required this.summary});

  final DaySummary summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final controller = ref.read(weatherControllerProvider.notifier);
    return Row(
      children: [
        Icon(_iconOf(summary.profile), size: 20, color: AppTokens.brand),
        const SizedBox(width: AppTokens.spacingXs),
        Expanded(child: Text(summary.headline, style: text.titleSmall)),
        PopupMenuButton<String>(
          tooltip: 'Pengaturan cuaca',
          onSelected: (value) async {
            if (value == 'lokasi') {
              final result = await controller.updateLocation();
              if (context.mounted) _showFailure(context, result);
            } else {
              await controller.disable();
            }
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'lokasi', child: Text('Perbarui lokasi')),
            PopupMenuItem(value: 'matikan', child: Text('Matikan cuaca')),
          ],
        ),
      ],
    );
  }
}
