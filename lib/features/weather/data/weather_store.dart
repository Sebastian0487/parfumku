import 'dart:convert';
import 'dart:io';

import '../domain/weather_models.dart';

/// Satu berkas JSON berisi status fitur, lokasi kasar, dan cache prakiraan.
class WeatherStore {
  WeatherStore(this._file);

  final File _file;

  Future<WeatherState> read() async {
    try {
      if (!await _file.exists()) return WeatherState.off;
      final json = jsonDecode(await _file.readAsString());
      return WeatherState.fromJson(json as Map<String, dynamic>);
    } catch (_) {
      return WeatherState.off;
    }
  }

  Future<void> write(WeatherState state) =>
      _file.writeAsString(jsonEncode(state.toJson()));

  Future<void> clear() async {
    if (await _file.exists()) await _file.delete();
  }
}
