import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:parfum_application_1/core/db/db_providers.dart';
import 'package:parfum_application_1/features/today/ui/today_providers.dart';
import 'package:parfum_application_1/features/weather/data/location_service.dart';
import 'package:parfum_application_1/features/weather/data/weather_client.dart';
import 'package:parfum_application_1/features/weather/data/weather_store.dart';
import 'package:parfum_application_1/features/weather/domain/weather_models.dart';
import 'package:parfum_application_1/features/weather/ui/weather_providers.dart';

import '../../helpers/snapshots.dart';

class FakeLocation implements LocationService {
  FakeLocation(this.outcome);

  LocationOutcome outcome;

  @override
  Future<LocationOutcome> locate() async => outcome;
}

LocationOutcome at(double lat, double lon) =>
    (point: GeoPoint(lat, lon), failure: null);

LocationOutcome fail(LocationFailure f) => (point: null, failure: f);

List<HourlyWeather> hoursFor(
  DateTime day, {
  double temp = 26,
  int rainyHours = 0,
}) => [
  for (var h = 0; h < 24; h++)
    HourlyWeather(
      time: DateTime(day.year, day.month, day.day, h),
      tempC: temp,
      humidity: 60,
      precipMm: h < rainyHours ? 1.0 : 0.0,
    ),
];

Map<String, dynamic> apiBody(List<HourlyWeather> hours) => {
  'hourly': {
    'time': [for (final h in hours) h.time.toIso8601String()],
    'temperature_2m': [for (final h in hours) h.tempC],
    'relative_humidity_2m': [for (final h in hours) h.humidity],
    'precipitation': [for (final h in hours) h.precipMm],
  },
};

void main() {
  final now = DateTime(2026, 12, 20, 9);
  final tomorrow = DateTime(2026, 12, 21);
  late Directory dir;
  late File file;
  late WeatherStore store;
  late int calls;
  late bool apiFails;
  late FakeLocation location;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('weather_controller_test');
    file = File('${dir.path}/weather_cache.json');
    store = WeatherStore(file);
    calls = 0;
    apiFails = false;
    location = FakeLocation(at(-6.21, 106.85));
  });

  tearDown(() => dir.deleteSync(recursive: true));

  ProviderContainer makeContainer({Object? storeError}) {
    final c = ProviderContainer(
      overrides: [
        weatherNowProvider.overrideWithValue(() => now),
        if (storeError != null)
          weatherStoreProvider.overrideWith((ref) => throw storeError)
        else
          weatherStoreProvider.overrideWith((ref) async => store),
        weatherClientProvider.overrideWithValue(
          WeatherClient(
            MockClient((_) async {
              calls++;
              if (apiFails) return http.Response('galat', 500);
              return http.Response(
                jsonEncode(
                  apiBody([
                    ...hoursFor(now, temp: 24, rainyHours: 18),
                    ...hoursFor(tomorrow),
                  ]),
                ),
                200,
              );
            }),
          ),
        ),
        locationServiceProvider.overrideWithValue(location),
      ],
    );
    addTearDown(c.dispose);
    return c;
  }

  Future<WeatherController> boot(ProviderContainer c) async {
    await c.read(weatherControllerProvider.future);
    final n = c.read(weatherControllerProvider.notifier);
    await n.settled;
    return n;
  }

  test('enable stores location and fetches', () async {
    final c = makeContainer();
    final n = await boot(c);
    expect(await n.enable(), EnableResult.ok);
    final s = c.read(weatherControllerProvider).value!;
    expect(s.enabled, isTrue);
    expect(s.location, const GeoPoint(-6.21, 106.85));
    expect(s.hours, isNotEmpty);
    expect(file.existsSync(), isTrue);
    final days = c.read(weatherDaysProvider)!;
    expect(days.today.profile, WeatherProfile.hujan);
    expect(days.tomorrow, isNotNull);
  });

  test('enable failures keep the feature off', () async {
    final c = makeContainer();
    final n = await boot(c);
    final cases = {
      LocationFailure.serviceOff: EnableResult.serviceOff,
      LocationFailure.denied: EnableResult.denied,
      LocationFailure.deniedForever: EnableResult.deniedForever,
      LocationFailure.timeout: EnableResult.timeout,
      LocationFailure.unavailable: EnableResult.unavailable,
      LocationFailure.error: EnableResult.error,
    };
    for (final e in cases.entries) {
      location.outcome = fail(e.key);
      expect(await n.enable(), e.value);
      expect(c.read(weatherControllerProvider).value!.enabled, isFalse);
    }
    expect(calls, 0);
  });

  WeatherState cached({required DateTime fetchedAt, List<HourlyWeather>? h}) =>
      WeatherState(
        enabled: true,
        location: const GeoPoint(-6.21, 106.85),
        fetchedAt: fetchedAt,
        hours: h ?? [...hoursFor(now), ...hoursFor(tomorrow)],
      );

  test('fresh cache is not refetched', () async {
    await store.write(cached(fetchedAt: now.subtract(const Duration(hours: 1))));
    await boot(makeContainer());
    expect(calls, 0);
  });

  test('stale cache is refetched', () async {
    await store.write(cached(fetchedAt: now.subtract(const Duration(hours: 4))));
    await boot(makeContainer());
    expect(calls, 1);
  });

  test('cache from yesterday is refetched', () async {
    await store.write(cached(fetchedAt: DateTime(2026, 12, 19, 23)));
    await boot(makeContainer());
    expect(calls, 1);
  });

  test('failed refresh keeps the old cache', () async {
    apiFails = true;
    final old = cached(fetchedAt: now.subtract(const Duration(hours: 4)));
    await store.write(old);
    final c = makeContainer();
    await boot(c);
    final s = c.read(weatherControllerProvider).value!;
    expect(s.enabled, isTrue);
    expect(s.hours, hasLength(old.hours.length));
  });

  test('yesterday cache still serves today', () async {
    apiFails = true;
    final yesterday = DateTime(2026, 12, 19);
    await store.write(
      cached(
        fetchedAt: DateTime(2026, 12, 19, 23),
        h: [...hoursFor(yesterday), ...hoursFor(now)],
      ),
    );
    final c = makeContainer();
    await boot(c);
    final days = c.read(weatherDaysProvider)!;
    expect(days.today, isNotNull);
    expect(days.tomorrow, isNull);
  });

  test('disable clears everything', () async {
    final c = makeContainer();
    final n = await boot(c);
    await n.enable();
    await n.disable();
    expect(c.read(weatherControllerProvider).value!.enabled, isFalse);
    expect(file.existsSync(), isFalse);
    expect(c.read(weatherDaysProvider), isNull);
  });

  test('broken storage is treated as off', () async {
    final c = makeContainer(storeError: StateError('tidak ada plugin'));
    await boot(c);
    final s = c.read(weatherControllerProvider);
    expect(s.hasError, isFalse);
    expect(s.value!.enabled, isFalse);
  });

  test('tomorrow picks are not blocked by usage today', () async {
    await store.write(cached(fetchedAt: now.subtract(const Duration(hours: 1))));
    final usedToday = snap(
      name: 'Hangat',
      accords: ['vanilla'],
      remainingMl: 50,
      lastUsedAt: DateTime(2026, 12, 20, 8),
    );
    final c = ProviderContainer(
      overrides: [
        weatherNowProvider.overrideWithValue(() => now),
        weatherStoreProvider.overrideWith((ref) async => store),
        bottleSnapshotsProvider.overrideWith((ref) => Stream.value([usedToday])),
        userOccasionsProvider.overrideWith((ref) => Stream.value(const {})),
        weatherClientProvider.overrideWithValue(
          WeatherClient(MockClient((_) async => http.Response('', 500))),
        ),
        locationServiceProvider.overrideWithValue(location),
      ],
    );
    addTearDown(c.dispose);
    await boot(c);
    await c.read(bottleSnapshotsProvider.future);
    final today = c.read(
      weatherPicksProvider((tomorrow: false, occasion: null)),
    )!;
    final next = c.read(weatherPicksProvider((tomorrow: true, occasion: null)))!;
    expect(today.allUsedToday, isTrue);
    expect(next.picks.map((p) => p.bottle.perfumeName), ['Hangat']);
  });
}
