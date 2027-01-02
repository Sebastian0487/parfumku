import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_card.dart';
import '../../usage/ui/spray_sheet.dart';
import '../../weather/ui/weather_providers.dart';
import '../../weather/ui/weather_widgets.dart';
import '../domain/day_part.dart';
import '../domain/occasion.dart';
import '../domain/today_picker.dart';
import 'today_providers.dart';

class TodayCard extends ConsumerStatefulWidget {
  const TodayCard({super.key});

  @override
  ConsumerState<TodayCard> createState() => _TodayCardState();
}

class _TodayCardState extends ConsumerState<TodayCard> {
  Occasion? _occasion;
  bool _tomorrow = false;

  @override
  Widget build(BuildContext context) {
    final days = ref.watch(weatherDaysProvider);
    final hasTomorrow = days?.tomorrow != null;
    final showTomorrow = _tomorrow && hasTomorrow;
    final summary = showTomorrow ? days?.tomorrow : days?.today;
    final weatherResult = summary == null
        ? null
        : ref.watch(
            weatherPicksProvider((tomorrow: showTomorrow, occasion: _occasion)),
          );
    final TodayResult result =
        weatherResult ?? ref.watch(todayProvider(_occasion));
    final text = Theme.of(context).textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pakai apa hari ini?', style: text.titleMedium),
          const SizedBox(height: AppTokens.spacingSm),
          Wrap(
            spacing: AppTokens.spacingSm,
            runSpacing: AppTokens.spacingXs,
            children: [
              for (final o in <Occasion?>[null, ...Occasion.values])
                ChoiceChip(
                  label: Text(o?.label ?? 'Bebas'),
                  selected: _occasion == o,
                  onSelected: (_) => setState(() => _occasion = o),
                ),
            ],
          ),
          const SizedBox(height: AppTokens.spacingSm),
          if (summary != null) ...[
            if (hasTomorrow)
              Padding(
                padding: const EdgeInsets.only(bottom: AppTokens.spacingXs),
                child: SegmentedButton<bool>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: false, label: Text('Hari ini')),
                    ButtonSegment(value: true, label: Text('Besok')),
                  ],
                  selected: {showTomorrow},
                  onSelectionChanged: (s) => setState(() => _tomorrow = s.first),
                ),
              ),
            WeatherSummaryHeader(summary: summary),
          ] else ...[
            if (dayPartOf(DateTime.now()) != DayPart.sore)
              Text(
                'Disesuaikan dengan waktu: ${dayPartOf(DateTime.now()).label} hari',
                style: text.bodySmall?.copyWith(color: context.colors.inkMuted),
              ),
            const WeatherEnableTile(),
          ],
          if (result.allUsedToday)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: AppTokens.spacingSm),
              child: Text('Semua parfum sudah dipakai hari ini'),
            ),
          for (final pick in result.picks) _PickTile(pick: pick),
        ],
      ),
    );
  }
}

class _PickTile extends StatelessWidget {
  const _PickTile({required this.pick});

  final TodayPick pick;

  @override
  Widget build(BuildContext context) {
    final b = pick.bottle;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(b.perfumeName),
      subtitle: Text('${b.brand} · ${pick.reason}'),
      trailing: IconButton.filledTonal(
        tooltip: 'Semprot',
        icon: const Icon(Icons.water_drop_outlined),
        onPressed: () => showSprayCounterSheet(context, b),
      ),
      onTap: () => showSprayCounterSheet(context, b),
    );
  }
}
