import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/today/domain/day_part.dart';
import 'package:parfum_application_1/features/today/domain/today_picker.dart';
import 'package:parfum_application_1/features/weather/domain/weather_models.dart';
import 'package:parfum_application_1/features/weather/domain/weather_thresholds.dart';

import '../../helpers/snapshots.dart';

void main() {
  final now = DateTime(2026, 12, 20, 13);
  final twoDaysAgo = now.subtract(const Duration(days: 2));
  final fresh = snap(
    name: 'Segar',
    accords: ['citrus'],
    remainingMl: 50,
    lastUsedAt: twoDaysAgo,
  );
  final warm = snap(
    name: 'Hangat',
    accords: ['vanilla'],
    remainingMl: 50,
    lastUsedAt: twoDaysAgo,
  );

  TodayResult pick(
    WeatherProfile? weather, {
    DayPart? dayPart,
    DateTime? at,
    List<BottleSnapshot>? bottles,
  }) => pickForToday(
    bottles: bottles ?? [warm, fresh],
    userChoices: const {},
    occasion: null,
    now: at ?? now,
    dayPart: dayPart,
    weather: weather,
  );

  List<String> order(WeatherProfile? weather, {DayPart? dayPart}) => pick(
    weather,
    dayPart: dayPart,
  ).picks.map((p) => p.bottle.perfumeName).toList();

  test('hujan puts warm first, panas puts fresh first', () {
    expect(order(WeatherProfile.hujan).first, 'Hangat');
    expect(order(WeatherProfile.panas).first, 'Segar');
  });

  test('weather replaces the day part', () {
    expect(
      order(WeatherProfile.hujan, dayPart: DayPart.siang).first,
      'Hangat',
    );
  });

  test('mendung changes nothing', () {
    expect(order(WeatherProfile.mendung), order(null));
  });

  test('nothing is removed because of weather', () {
    expect(order(WeatherProfile.hujan), hasLength(2));
  });

  test('weather reason comes first', () {
    final warmPick = pick(
      WeatherProfile.hujan,
    ).picks.firstWhere((p) => p.bottle.perfumeName == 'Hangat');
    expect(warmPick.reason, 'Pas untuk hari hujan');
  });

  test('today excludes bottles used today, tomorrow does not', () {
    final usedToday = snap(
      name: 'Hangat',
      accords: ['vanilla'],
      remainingMl: 50,
      lastUsedAt: now,
    );
    final today = pick(WeatherProfile.hujan, bottles: [usedToday]);
    expect(today.picks, isEmpty);
    expect(today.allUsedToday, isTrue);

    final tomorrow = pick(
      WeatherProfile.hujan,
      bottles: [usedToday],
      at: DateTime(2026, 12, 21, kTomorrowReferenceHour),
    );
    expect(tomorrow.picks.map((p) => p.bottle.perfumeName), ['Hangat']);
    expect(tomorrow.allUsedToday, isFalse);
  });
}
