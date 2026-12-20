import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../domain/weather_models.dart';

class WeatherFetchException implements Exception {
  const WeatherFetchException(this.message);

  final String message;

  @override
  String toString() => 'WeatherFetchException: $message';
}

const _timeout = Duration(seconds: 10);

/// Mengubah jawaban Open-Meteo menjadi jam-jam prakiraan. Jam yang salah satu
/// nilainya kosong dilewati.
List<HourlyWeather> parseHourly(Map<String, dynamic> json) {
  final hourly = json['hourly'];
  if (hourly is! Map<String, dynamic>) return const [];
  final times = hourly['time'];
  final temps = hourly['temperature_2m'];
  final hums = hourly['relative_humidity_2m'];
  final rains = hourly['precipitation'];
  if (times is! List || temps is! List || hums is! List || rains is! List) {
    return const [];
  }
  final result = <HourlyWeather>[];
  for (var i = 0; i < times.length; i++) {
    if (i >= temps.length || i >= hums.length || i >= rains.length) break;
    final time = times[i];
    final temp = temps[i];
    final hum = hums[i];
    final rain = rains[i];
    if (time is! String || temp is! num || hum is! num || rain is! num) {
      continue;
    }
    final parsed = DateTime.tryParse(time);
    if (parsed == null) continue;
    result.add(
      HourlyWeather(
        time: parsed,
        tempC: temp.toDouble(),
        humidity: hum.toDouble(),
        precipMm: rain.toDouble(),
      ),
    );
  }
  return result;
}

class WeatherClient {
  WeatherClient(this._client);

  final http.Client _client;

  Future<List<HourlyWeather>> fetchHourly(GeoPoint p) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '${p.lat}',
      'longitude': '${p.lon}',
      'hourly': 'temperature_2m,relative_humidity_2m,precipitation',
      'forecast_days': '2',
      'timezone': 'auto',
    });
    try {
      final response = await _client.get(uri).timeout(_timeout);
      if (response.statusCode != 200) {
        throw WeatherFetchException('status ${response.statusCode}');
      }
      final body = jsonDecode(response.body);
      if (body is! Map<String, dynamic>) {
        throw const WeatherFetchException('bentuk jawaban tidak dikenal');
      }
      return parseHourly(body);
    } on WeatherFetchException {
      rethrow;
    } catch (e) {
      throw WeatherFetchException('$e');
    }
  }
}
