import 'dart:math';

import '../../collection/domain/collection_models.dart';
import 'occasion.dart';

const kMaxIdleDaysScore = 60;
const kRemainingScoreWeight = 0.3;
const kIdleWeeksReasonDays = 14;
const kFullReasonFraction = 0.8;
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

double _score(BottleSnapshot b, DateTime now) =>
    min(_idleDays(b, now), kMaxIdleDaysScore) +
    b.remainingFraction * 100 * kRemainingScoreWeight;

String _reason(BottleSnapshot b, DateTime now, Occasion? occasion) {
  final idle = _idleDays(b, now);
  if (idle >= kIdleWeeksReasonDays) return 'Belum dipakai ${idle ~/ 7} minggu';
  if (b.remainingFraction >= kFullReasonFraction) {
    return 'Masih ${(b.remainingFraction * 100).round()}% — ayo dipakai';
  }
  return occasion == null
      ? 'Siap dipakai hari ini'
      : 'Cocok untuk ${occasion.label.toLowerCase()}';
}

List<BottleSnapshot> _bestPerPerfume(
  Iterable<BottleSnapshot> bottles,
  DateTime now,
) {
  final best = <int, BottleSnapshot>{};
  for (final b in bottles) {
    final current = best[b.perfumeId];
    if (current == null || _score(b, now) > _score(current, now)) {
      best[b.perfumeId] = b;
    }
  }
  return best.values.toList()
    ..sort((a, b) => _score(b, now).compareTo(_score(a, now)));
}

TodayResult pickForToday({
  required List<BottleSnapshot> bottles,
  required Map<int, Set<Occasion>> userChoices,
  required Occasion? occasion,
  required DateTime now,
  int limit = 3,
}) {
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
  final ranked = _bestPerPerfume(fallback ? available : matching, now);
  return TodayResult(
    picks: [
      for (final b in ranked.take(limit))
        TodayPick(
          bottle: b,
          reason: fallback ? kFallbackReason : _reason(b, now, occasion),
        ),
    ],
    allUsedToday: false,
    fallback: fallback,
  );
}
