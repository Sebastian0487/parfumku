import 'package:intl/intl.dart';

import '../../collection/domain/collection_models.dart';
import '../../finance/domain/finance_summary.dart';
import '../../insights/domain/scent_dna.dart';
import '../../try_list/domain/try_item.dart';
import '../../usage/domain/usage_entry.dart';

const kRecapTopCount = 3;
const kRecapReadyUntilDay = 7;
const kMinStreakToShow = 2;

class RecapPeriod {
  const RecapPeriod.month(this.year, int this.month);
  const RecapPeriod.year(this.year) : month = null;

  final int year;
  final int? month;

  bool get isYear => month == null;

  DateTime get start => DateTime(year, month ?? 1);

  DateTime get end => isYear ? DateTime(year + 1) : DateTime(year, month! + 1);

  bool contains(DateTime t) => !t.isBefore(start) && t.isBefore(end);

  RecapPeriod get previous => isYear
      ? RecapPeriod.year(year - 1)
      : (month == 1
            ? RecapPeriod.month(year - 1, 12)
            : RecapPeriod.month(year, month! - 1));

  RecapPeriod get next => isYear
      ? RecapPeriod.year(year + 1)
      : (month == 12
            ? RecapPeriod.month(year + 1, 1)
            : RecapPeriod.month(year, month! + 1));

  String get label =>
      isYear ? '$year' : DateFormat('MMMM y', 'id_ID').format(start);

  @override
  bool operator ==(Object other) =>
      other is RecapPeriod && other.year == year && other.month == month;

  @override
  int get hashCode => Object.hash(year, month);

  @override
  String toString() => 'RecapPeriod($label)';
}

class PerfumeUsage {
  const PerfumeUsage({
    required this.bottle,
    required this.ml,
    required this.sprays,
  });

  final BottleSnapshot bottle;
  final double ml;
  final int sprays;
}

class Recap {
  const Recap({
    required this.period,
    required this.sprays,
    required this.ml,
    required this.daysWorn,
    required this.totalDays,
    required this.longestStreak,
    required this.top,
    required this.topFamily,
    required this.aromaSentence,
    required this.wearTime,
    required this.bought,
    required this.emptied,
    required this.sold,
    required this.spent,
    required this.earned,
    required this.tried,
    required this.liked,
  });

  final RecapPeriod period;
  final int sprays;
  final double ml;
  final int daysWorn;
  final int totalDays;
  final int longestStreak;
  final List<PerfumeUsage> top;
  final ScentFamily? topFamily;
  final String? aromaSentence;
  final WearTime wearTime;
  final int bought;
  final int emptied;
  final int sold;
  final int spent;
  final int earned;
  final int tried;
  final int liked;

  bool get hasUsage => sprays > 0;
  int get net => spent - earned;
}

DateTime _day(DateTime t) => DateTime(t.year, t.month, t.day);

int _longestStreak(Set<DateTime> days) {
  final sorted = days.toList()..sort();
  var best = 0;
  var run = 0;
  DateTime? prev;
  for (final d in sorted) {
    run = prev != null && DateTime(prev.year, prev.month, prev.day + 1) == d
        ? run + 1
        : 1;
    if (run > best) best = run;
    prev = d;
  }
  return best;
}

int _totalDays(RecapPeriod period, DateTime now) {
  final end = period.contains(now)
      ? DateTime(now.year, now.month, now.day + 1)
      : period.end;
  var days = 0;
  for (
    var d = period.start;
    d.isBefore(end);
    d = DateTime(d.year, d.month, d.day + 1)
  ) {
    days++;
  }
  return days;
}

Recap buildRecap({
  required RecapPeriod period,
  required List<BottleSnapshot> bottles,
  required List<UsageEntryWithBottle> usage,
  required List<PurchaseRecord> purchases,
  required List<SaleRecord> sales,
  required List<TryItem> tries,
  required DateTime now,
}) {
  final inPeriod = [
    for (final u in usage)
      if (period.contains(u.entry.usedAt)) u,
  ];
  final byBottle = {for (final b in bottles) b.bottleId: b};

  final perPerfume = <int, PerfumeUsage>{};
  final accordMl = <String, double>{};
  for (final u in inPeriod) {
    final bottle = byBottle[u.bottleId];
    if (bottle == null) continue;
    final current = perPerfume[u.perfumeId];
    perPerfume[u.perfumeId] = PerfumeUsage(
      bottle: current?.bottle ?? bottle,
      ml: (current?.ml ?? 0) + u.entry.ml,
      sprays: (current?.sprays ?? 0) + u.entry.sprays,
    );
    for (final a in bottle.accords) {
      accordMl[a.accord] = (accordMl[a.accord] ?? 0) + a.weight * u.entry.ml;
    }
  }
  final top = perPerfume.values.toList()..sort((a, b) => b.ml.compareTo(a.ml));

  final families = familyShares(accordMl);
  final topFamily = families.isEmpty
      ? null
      : families.entries.reduce((a, b) => b.value > a.value ? b : a).key;
  final time = wearTime(inPeriod);
  final days = {for (final u in inPeriod) _day(u.entry.usedAt)};
  final periodSales = [
    for (final s in sales)
      if (period.contains(s.date)) s,
  ];
  final periodTries = [
    for (final t in tries)
      if (t.triedAt != null && period.contains(t.triedAt!)) t,
  ];

  return Recap(
    period: period,
    sprays: inPeriod.fold(0, (s, u) => s + u.entry.sprays),
    ml: inPeriod.fold(0.0, (s, u) => s + u.entry.ml),
    daysWorn: days.length,
    totalDays: _totalDays(period, now),
    longestStreak: _longestStreak(days),
    top: top.take(kRecapTopCount).toList(),
    topFamily: topFamily,
    aromaSentence: families.isEmpty ? null : dnaSentence(families, time),
    wearTime: time,
    bought: bottles
        .where((b) => b.isFull)
        .where((b) => period.contains(b.purchaseDate ?? b.startedAt))
        .length,
    emptied: bottles
        .where(
          (b) =>
              b.isFull &&
              b.status == BottleStatus.empty &&
              b.lastUsedAt != null &&
              period.contains(b.lastUsedAt!),
        )
        .length,
    sold: periodSales.length,
    spent: purchases
        .where((p) => period.contains(p.date))
        .fold(0, (s, p) => s + p.price),
    earned: periodSales.fold(0, (s, x) => s + x.price),
    tried: periodTries.length,
    liked: periodTries.where((t) => t.verdict == TryVerdict.like).length,
  );
}

enum RecapCard {
  opening,
  total,
  streak,
  champions,
  aroma,
  habit,
  collection,
  money,
  adventure,
  closing,
}

List<RecapCard> recapCards(Recap r) {
  if (!r.hasUsage) return [];
  return [
    RecapCard.opening,
    RecapCard.total,
    if (r.longestStreak >= kMinStreakToShow) RecapCard.streak,
    if (r.top.isNotEmpty) RecapCard.champions,
    if (r.topFamily != null) RecapCard.aroma,
    RecapCard.habit,
    if (r.bought + r.emptied + r.sold > 0) RecapCard.collection,
    if (r.spent + r.earned > 0) RecapCard.money,
    if (r.tried > 0) RecapCard.adventure,
    RecapCard.closing,
  ];
}

({RecapPeriod period, bool ready}) homeRecapOffer(DateTime now) {
  final current = RecapPeriod.month(now.year, now.month);
  return now.day <= kRecapReadyUntilDay
      ? (period: current.previous, ready: true)
      : (period: current, ready: false);
}
