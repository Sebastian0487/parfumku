import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/weather/domain/weather_affinity.dart';
import 'package:parfum_application_1/features/weather/domain/weather_models.dart';
import 'package:parfum_application_1/features/weather/domain/weather_summary.dart';

List<HourlyWeather> hoursOf(
  DateTime day, {
  required double temp,
  double humidity = 60,
  int rainyHours = 0,
  int count = 24,
}) => [
  for (var h = 0; h < count; h++)
    HourlyWeather(
      time: DateTime(day.year, day.month, day.day, h),
      tempC: temp,
      humidity: humidity,
      precipMm: h < rainyHours ? 1.0 : 0.0,
    ),
];

void main() {
  final d = DateTime(2026, 12, 20);

  WeatherProfile? profileOf(List<HourlyWeather> hours) =>
      summarizeDay(hours, d)?.profile;

  test('10 of 24 rainy hours is hujan, 9 of 24 is only mendung', () {
    expect(
      profileOf(hoursOf(d, temp: 26, rainyHours: 10)),
      WeatherProfile.hujan,
    );
    expect(
      profileOf(hoursOf(d, temp: 26, rainyHours: 9)),
      WeatherProfile.mendung,
    );
  });

  test('rain beats heat', () {
    expect(
      profileOf(hoursOf(d, temp: 32, rainyHours: 12)),
      WeatherProfile.hujan,
    );
  });

  test('hot or hot and humid is panas', () {
    expect(
      profileOf(hoursOf(d, temp: 31, humidity: 60)),
      WeatherProfile.panas,
    );
    expect(
      profileOf(hoursOf(d, temp: 28, humidity: 75)),
      WeatherProfile.panas,
    );
    expect(
      profileOf(hoursOf(d, temp: 28, humidity: 74)),
      WeatherProfile.cerah,
    );
    expect(
      profileOf(hoursOf(d, temp: 27.9, humidity: 90)),
      WeatherProfile.cerah,
    );
  });

  test('a little rain is mendung, almost none is cerah', () {
    expect(
      profileOf(hoursOf(d, temp: 26, rainyHours: 4)),
      WeatherProfile.mendung,
    );
    expect(
      profileOf(hoursOf(d, temp: 26, rainyHours: 3)),
      WeatherProfile.cerah,
    );
  });

  test('only the requested date counts', () {
    final tomorrow = DateTime(2026, 12, 21);
    final hours = [
      ...hoursOf(d, temp: 26),
      ...hoursOf(tomorrow, temp: 26, rainyHours: 12),
    ];
    expect(summarizeDay(hours, d)!.profile, WeatherProfile.cerah);
    expect(summarizeDay(hours, tomorrow)!.profile, WeatherProfile.hujan);
  });

  test('fewer than 12 hours gives no summary', () {
    expect(summarizeDay(hoursOf(d, temp: 26, count: 11), d), isNull);
    expect(summarizeDay(hoursOf(d, temp: 26, count: 12), d), isNotNull);
  });

  test('headline', () {
    String headline(double temp, int rainy, {double humidity = 60}) =>
        summarizeDay(
          hoursOf(d, temp: temp, rainyHours: rainy, humidity: humidity),
          d,
        )!.headline;
    expect(headline(24, 18), 'Hujan hampir seharian · 24 °C');
    expect(headline(24, 10), 'Sering hujan · 24 °C');
    expect(headline(31, 0), 'Panas dan lembap · 31 °C');
    expect(headline(26, 0), 'Cerah · 26 °C');
    expect(headline(26, 4), 'Mendung, sempat hujan · 26 °C');
  });

  test('affinity', () {
    const seasons = (winter: 0.4, autumn: 0.3, spring: 0.2, summer: 0.1);
    final fresh = rankedAccords(['citrus', 'aquatic']);
    expect(
      weatherAffinity(WeatherProfile.hujan, seasons, const []),
      closeTo(0.7, 1e-9),
    );
    expect(
      weatherAffinity(WeatherProfile.panas, null, fresh),
      closeTo(1, 1e-9),
    );
    expect(
      weatherAffinity(WeatherProfile.cerah, null, fresh),
      closeTo(0.75, 1e-9),
    );
    expect(
      weatherAffinity(WeatherProfile.hujan, null, fresh),
      closeTo(0, 1e-9),
    );
    expect(weatherAffinity(WeatherProfile.mendung, seasons, fresh), isNull);
    expect(weatherAffinity(WeatherProfile.panas, null, const []), isNull);
  });
}
