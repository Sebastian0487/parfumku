import 'weather_models.dart';
import 'weather_thresholds.dart';

WeatherProfile classifyDay({
  required double avgTempC,
  required double rainFraction,
  required double avgHumidity,
}) {
  if (rainFraction >= kRainyDayFraction) return WeatherProfile.hujan;
  if (avgTempC >= kHotTempC ||
      (avgTempC >= kWarmTempC && avgHumidity >= kHumidPercent)) {
    return WeatherProfile.panas;
  }
  if (rainFraction >= kCloudyDayFraction) return WeatherProfile.mendung;
  return WeatherProfile.cerah;
}

/// Ringkasan satu hari penuh; null bila datanya kurang dari
/// [kMinHoursForSummary] jam.
DaySummary? summarizeDay(List<HourlyWeather> hours, DateTime day) {
  final list = [
    for (final h in hours)
      if (h.time.year == day.year &&
          h.time.month == day.month &&
          h.time.day == day.day)
        h,
  ];
  if (list.length < kMinHoursForSummary) return null;
  final n = list.length;
  final avgTemp = list.fold<double>(0, (s, h) => s + h.tempC) / n;
  final avgHumidity = list.fold<double>(0, (s, h) => s + h.humidity) / n;
  final rainFraction = list.where((h) => h.precipMm >= kRainHourMm).length / n;
  return DaySummary(
    date: DateTime(day.year, day.month, day.day),
    avgTempC: avgTemp,
    rainFraction: rainFraction,
    avgHumidity: avgHumidity,
    profile: classifyDay(
      avgTempC: avgTemp,
      rainFraction: rainFraction,
      avgHumidity: avgHumidity,
    ),
  );
}
