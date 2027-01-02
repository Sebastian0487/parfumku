import '../../collection/domain/collection_models.dart';

const kIgnoreIdleMonths = 3;

class IdleBottle {
  const IdleBottle(this.bottle, this.monthsIdle);

  final BottleSnapshot bottle;
  final int monthsIdle;
}

int _fullMonthsBetween(DateTime from, DateTime to) {
  final months = (to.year - from.year) * 12 + to.month - from.month;
  return to.day < from.day ? months - 1 : months;
}

List<IdleBottle> findIdleBottles(
  List<BottleSnapshot> bottles, {
  required DateTime now,
  required int idleMonths,
}) {
  final threshold = DateTime(now.year, now.month - idleMonths, now.day);
  final result = <IdleBottle>[];
  for (final b in bottles) {
    if (!b.isActive || !b.isFull) continue;
    if (b.ignoredUntil != null && b.ignoredUntil!.isAfter(now)) continue;
    final reference = b.lastUsedAt ?? b.startedAt;
    if (reference.isAfter(threshold)) continue;
    result.add(IdleBottle(b, _fullMonthsBetween(reference, now)));
  }
  result.sort((a, b) => b.monthsIdle.compareTo(a.monthsIdle));
  return result;
}

DateTime ignoreUntilFrom(DateTime now) =>
    DateTime(now.year, now.month + kIgnoreIdleMonths, now.day);
