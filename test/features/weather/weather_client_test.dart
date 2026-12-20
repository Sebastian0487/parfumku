import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:parfum_application_1/features/weather/data/weather_client.dart';
import 'package:parfum_application_1/features/weather/domain/weather_models.dart';

Map<String, dynamic> sample({List<Object?>? temps}) => {
  'hourly': {
    'time': ['2026-12-20T00:00', '2026-12-20T01:00'],
    'temperature_2m': temps ?? [25.5, 25.0],
    'relative_humidity_2m': [80, 82],
    'precipitation': [0.0, 1.2],
  },
};

void main() {
  test('parses hourly arrays', () {
    final hours = parseHourly(sample());
    expect(hours, hasLength(2));
    expect(hours[1].precipMm, 1.2);
    expect(hours[0].time, DateTime(2026, 12, 20, 0));
    expect(hours[0].humidity, 80);
  });

  test('skips hours with null values', () {
    expect(parseHourly(sample(temps: [25.5, null])), hasLength(1));
  });

  test('request has the expected query', () async {
    late Uri seen;
    final client = WeatherClient(
      MockClient((request) async {
        seen = request.url;
        return http.Response(jsonEncode(sample()), 200);
      }),
    );
    await client.fetchHourly(const GeoPoint(-6.21, 106.85));
    expect(seen.host, 'api.open-meteo.com');
    expect(seen.path, '/v1/forecast');
    expect(seen.queryParameters['latitude'], '-6.21');
    expect(seen.queryParameters['longitude'], '106.85');
    expect(seen.queryParameters['forecast_days'], '2');
    expect(seen.queryParameters['timezone'], 'auto');
    expect(
      seen.queryParameters['hourly'],
      'temperature_2m,relative_humidity_2m,precipitation',
    );
  });

  test('non-200 or invalid body throws WeatherFetchException', () {
    final failing = WeatherClient(
      MockClient((_) async => http.Response('galat', 500)),
    );
    final garbage = WeatherClient(
      MockClient((_) async => http.Response('bukan json', 200)),
    );
    const p = GeoPoint(-6.21, 106.85);
    expect(failing.fetchHourly(p), throwsA(isA<WeatherFetchException>()));
    expect(garbage.fetchHourly(p), throwsA(isA<WeatherFetchException>()));
  });
}
