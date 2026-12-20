import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/weather/data/weather_store.dart';
import 'package:parfum_application_1/features/weather/domain/weather_models.dart';

void main() {
  late Directory dir;
  late File file;
  late WeatherStore store;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('weather_store_test');
    file = File('${dir.path}/weather_cache.json');
    store = WeatherStore(file);
  });

  tearDown(() => dir.deleteSync(recursive: true));

  test('write then read keeps everything', () async {
    final state = WeatherState(
      enabled: true,
      location: const GeoPoint(-6.21, 106.85),
      fetchedAt: DateTime(2026, 12, 20, 9, 30),
      hours: [
        HourlyWeather(
          time: DateTime(2026, 12, 20, 9),
          tempC: 27.5,
          humidity: 80,
          precipMm: 0.4,
        ),
      ],
    );
    await store.write(state);
    final read = await store.read();
    expect(read.enabled, isTrue);
    expect(read.location, const GeoPoint(-6.21, 106.85));
    expect(read.fetchedAt, DateTime(2026, 12, 20, 9, 30));
    expect(read.hours, hasLength(1));
    expect(read.hours.single.time, DateTime(2026, 12, 20, 9));
    expect(read.hours.single.precipMm, 0.4);
  });

  test('missing file reads as off', () async {
    expect((await store.read()).enabled, isFalse);
  });

  test('broken file reads as off', () async {
    await file.writeAsString('{rusak');
    final read = await store.read();
    expect(read.enabled, isFalse);
    expect(read.hours, isEmpty);
  });

  test('clear deletes the file', () async {
    await store.write(const WeatherState(enabled: true));
    await store.clear();
    expect(file.existsSync(), isFalse);
    expect((await store.read()).enabled, isFalse);
  });
}
