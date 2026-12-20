import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/db/db_providers.dart';
import '../../today/domain/occasion.dart';
import '../../today/domain/today_picker.dart';
import '../../today/ui/today_providers.dart';
import '../data/location_service.dart';
import '../data/weather_client.dart';
import '../data/weather_store.dart';
import '../domain/weather_models.dart';
import '../domain/weather_summary.dart';
import '../domain/weather_thresholds.dart';

/// Jam sekarang; diganti di tes.
final weatherNowProvider = Provider<DateTime Function()>((_) => DateTime.now);

final weatherStoreProvider = FutureProvider<WeatherStore>((ref) async {
  final dir = await getApplicationSupportDirectory();
  return WeatherStore(File(p.join(dir.path, 'weather_cache.json')));
});

final weatherClientProvider = Provider<WeatherClient>((ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return WeatherClient(client);
});

final locationServiceProvider = Provider<LocationService>(
  (_) => GeolocatorLocationService(),
);

enum EnableResult {
  ok,
  serviceOff,
  denied,
  deniedForever,
  timeout,
  unavailable,
  error,
}

class WeatherController extends AsyncNotifier<WeatherState> {
  Future<void> _pending = Future.value();

  /// Selesai saat penyegaran latar belakang dari [build] berakhir (untuk tes).
  Future<void> get settled => _pending;

  DateTime _now() => ref.read(weatherNowProvider)();

  Future<WeatherStore?> _store() async {
    try {
      return await ref.read(weatherStoreProvider.future);
    } catch (_) {
      return null;
    }
  }

  bool _isStale(WeatherState s) {
    final at = s.fetchedAt;
    if (at == null || s.hours.isEmpty) return true;
    final now = _now();
    final sameDay =
        at.year == now.year && at.month == now.month && at.day == now.day;
    return !sameDay || now.difference(at) > kWeatherCacheMaxAge;
  }

  @override
  Future<WeatherState> build() async {
    final store = await _store();
    if (store == null) return WeatherState.off;
    final saved = await store.read();
    if (saved.enabled && saved.location != null && _isStale(saved)) {
      _pending = Future(refresh);
    }
    return saved;
  }

  Future<void> _save(WeatherState next) async {
    try {
      await (await _store())?.write(next);
    } catch (_) {}
  }

  Future<void> refresh() async {
    final current = state.value;
    final location = current?.location;
    if (current == null || !current.enabled || location == null) return;
    try {
      final hours = await ref.read(weatherClientProvider).fetchHourly(location);
      if (!ref.mounted) return;
      final latest = state.value;
      if (latest == null || !latest.enabled) return;
      final next = latest.copyWith(hours: hours, fetchedAt: _now());
      await _save(next);
      if (ref.mounted) state = AsyncData(next);
    } catch (_) {
      // Gagal ambil data: cache lama tetap dipakai.
    }
  }

  Future<EnableResult> enable() async {
    final outcome = await ref.read(locationServiceProvider).locate();
    final point = outcome.point;
    if (point == null) {
      return switch (outcome.failure) {
        LocationFailure.serviceOff => EnableResult.serviceOff,
        LocationFailure.denied => EnableResult.denied,
        LocationFailure.deniedForever => EnableResult.deniedForever,
        LocationFailure.timeout => EnableResult.timeout,
        LocationFailure.unavailable => EnableResult.unavailable,
        _ => EnableResult.error,
      };
    }
    final next = (state.value ?? WeatherState.off).copyWith(
      enabled: true,
      location: point,
    );
    await _save(next);
    if (!ref.mounted) return EnableResult.ok;
    state = AsyncData(next);
    await refresh();
    return EnableResult.ok;
  }

  Future<EnableResult> updateLocation() => enable();

  Future<void> disable() async {
    try {
      await (await _store())?.clear();
    } catch (_) {}
    if (ref.mounted) state = const AsyncData(WeatherState.off);
  }
}

final weatherControllerProvider =
    AsyncNotifierProvider<WeatherController, WeatherState>(
      WeatherController.new,
    );

class WeatherDays {
  const WeatherDays({required this.today, this.tomorrow});

  final DaySummary today;
  final DaySummary? tomorrow;
}

/// Null bila fitur mati, belum dimuat, atau data hari ini tidak cukup.
final weatherDaysProvider = Provider<WeatherDays?>((ref) {
  final state = ref.watch(weatherControllerProvider).value;
  if (state == null || !state.enabled) return null;
  final now = ref.watch(weatherNowProvider)();
  final today = summarizeDay(state.hours, now);
  if (today == null) return null;
  return WeatherDays(
    today: today,
    tomorrow: summarizeDay(
      state.hours,
      DateTime(now.year, now.month, now.day + 1),
    ),
  );
});

/// Saran parfum untuk hari ini atau besok menurut cuaca; null bila tidak ada
/// ringkasan hari itu.
final weatherPicksProvider =
    Provider.family<TodayResult?, ({bool tomorrow, Occasion? occasion})>((
      ref,
      args,
    ) {
      final days = ref.watch(weatherDaysProvider);
      final summary = args.tomorrow ? days?.tomorrow : days?.today;
      if (summary == null) return null;
      final now = ref.watch(weatherNowProvider)();
      final at = args.tomorrow
          ? DateTime(now.year, now.month, now.day + 1, kTomorrowReferenceHour)
          : now;
      return pickForToday(
        bottles: ref.watch(bottleSnapshotsProvider).value ?? const [],
        userChoices: ref.watch(userOccasionsProvider).value ?? const {},
        occasion: args.occasion,
        now: at,
        seasons: ref.watch(todaySeasonsProvider).value ?? const {},
        weather: summary.profile,
      );
    });
