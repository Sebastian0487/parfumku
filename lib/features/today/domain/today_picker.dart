import 'dart:math';

import '../../../core/domain/scent.dart';
import '../../collection/domain/collection_models.dart';
import '../../weather/domain/weather_affinity.dart';
import '../../weather/domain/weather_models.dart';
import 'day_part.dart';
import 'occasion.dart';

const kMaxIdleDaysScore = 60;
const kRemainingScoreWeight = 0.3;
const kIdleWeeksReasonDays = 14;
const kFullReasonFraction = 0.8;
const kDayPartWeight = 25.0;
const kDayPartReasonAffinity = 0.6;

/// Dorongan skor untuk dekan/sampel: makin sedikit sisanya, makin besar.
const kSmallBonusMax = 15.0;
const kSmallReasonFraction = 0.5;
const kFallbackReason =
    'Tidak ada yang pas untuk suasana ini — coba yang lama tak dipakai';

class TodayPick {
  const TodayPick({required this.bottle, required this.reason});

  final BottleSnapshot bottle;
  final String reason;
}

class TodayResult {
  const TodayResult({
    required this.picks,
    required this.allUsedToday,
    required this.fallback,
  });

  final List<TodayPick> picks;
  final bool allUsedToday;
  final bool fallback;
}

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

int _idleDays(BottleSnapshot b, DateTime now) =>
    max(0, now.difference(b.lastUsedAt ?? b.startedAt).inDays);

/// Waktu, cuaca, dan data musim untuk satu pemilihan. Tanpa [dayPart] dan
/// [weather] tidak ada pengaruh waktu sama sekali; [weather] menggantikan
/// [dayPart] bila keduanya ada.
class _Ctx {
  const _Ctx(this.now, this.dayPart, this.seasons, this.weather);

  final DateTime now;
  final DayPart? dayPart;
  final Map<int, Seasons> seasons;
  final WeatherProfile? weather;

  double? affinity(BottleSnapshot b) {
    final w = weather;
    if (w != null) return weatherAffinity(w, seasons[b.perfumeId], b.accords);
    final part = dayPart;
    return part == null
        ? null
        : dayAffinity(part, seasons[b.perfumeId], b.accords);
  }

  double score(BottleSnapshot b) {
    final base =
        min(_idleDays(b, now), kMaxIdleDaysScore) +
        b.remainingFraction * 100 * kRemainingScoreWeight;
    final small = b.isSmall
        ? kSmallBonusMax * (1 - b.remainingFraction.clamp(0.0, 1.0))
        : 0.0;
    final aff = affinity(b);
    return aff == null
        ? base + small
        : base + small + (aff - 0.5) * 2 * kDayPartWeight;
  }

  String reason(BottleSnapshot b, Occasion? occasion) {
    if (b.isSmall && b.remainingFraction <= kSmallReasonFraction) {
      return '${b.kind.label} tinggal '
          '${(b.remainingFraction * 100).round()}%, habiskan dulu';
    }
    final w = weather;
    if (w != null) {
      final wa = affinity(b);
      if (wa != null && wa >= kDayPartReasonAffinity) {
        return 'Pas untuk ${w.reasonLabel}';
      }
    }
    final idle = _idleDays(b, now);
    if (idle >= kIdleWeeksReasonDays) {
      return 'Belum dipakai ${idle ~/ 7} minggu';
    }
    if (b.remainingFraction >= kFullReasonFraction) {
      return 'Masih ${(b.remainingFraction * 100).round()}% — ayo dipakai';
    }
    final aff = affinity(b);
    if (weather == null &&
        aff != null &&
        aff >= kDayPartReasonAffinity) {
      return 'Pas untuk ${dayPart!.label} hari';
    }
    return occasion == null
        ? 'Siap dipakai hari ini'
        : 'Cocok untuk ${occasion.label.toLowerCase()}';
  }
}

List<BottleSnapshot> _bestPerPerfume(
  Iterable<BottleSnapshot> bottles,
  _Ctx ctx,
) {
  final best = <int, BottleSnapshot>{};
  for (final b in bottles) {
    final current = best[b.perfumeId];
    if (current == null || ctx.score(b) > ctx.score(current)) {
      best[b.perfumeId] = b;
    }
  }
  return best.values.toList()
    ..sort((a, b) => ctx.score(b).compareTo(ctx.score(a)));
}

TodayResult pickForToday({
  required List<BottleSnapshot> bottles,
  required Map<int, Set<Occasion>> userChoices,
  required Occasion? occasion,
  required DateTime now,
  int limit = 3,
  DayPart? dayPart,
  Map<int, Seasons> seasons = const {},
  WeatherProfile? weather,
}) {
  final ctx = _Ctx(now, dayPart, seasons, weather);
  final active = bottles.where((b) => b.isActive).toList();
  final available = [
    for (final b in active)
      if (b.lastUsedAt == null || !_sameDay(b.lastUsedAt!, now)) b,
  ];
  if (available.isEmpty) {
    return TodayResult(
      picks: const [],
      allUsedToday: active.isNotEmpty,
      fallback: false,
    );
  }

  final matching = occasion == null
      ? available
      : [
          for (final b in available)
            if (effectiveOccasions(b, userChoices).contains(occasion)) b,
        ];
  final fallback = matching.isEmpty;
  final ranked = _bestPerPerfume(fallback ? available : matching, ctx);
  return TodayResult(
    picks: [
      for (final b in ranked.take(limit))
        TodayPick(
          bottle: b,
          reason: fallback ? kFallbackReason : ctx.reason(b, occasion),
        ),
    ],
    allUsedToday: false,
    fallback: fallback,
  );
}
