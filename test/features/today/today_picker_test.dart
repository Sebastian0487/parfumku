import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/today/domain/occasion.dart';
import 'package:parfum_application_1/features/today/domain/today_picker.dart';

import '../../helpers/snapshots.dart';

void main() {
  final now = DateTime(2026, 11, 14, 0, 1);
  DateTime daysAgo(int d) => now.subtract(Duration(days: d));

  TodayResult pick(List<BottleSnapshot> bottles, Occasion? occasion) =>
      pickForToday(
        bottles: bottles,
        userChoices: const {},
        occasion: occasion,
        now: now,
      );

  test('filters by occasion', () {
    final citrus = snap(
      name: 'Citrus',
      accords: ['citrus'],
      lastUsedAt: daysAgo(5),
    );
    final vanilla = snap(
      name: 'Vanila',
      accords: ['vanilla'],
      lastUsedAt: daysAgo(5),
    );
    final r = pick([citrus, vanilla], Occasion.kencan);
    expect(r.picks.map((p) => p.bottle.perfumeName), ['Vanila']);
    expect(r.fallback, isFalse);
    expect(pick([citrus, vanilla], null).picks, hasLength(2));
  });

  test('"today" is the local calendar date', () {
    final usedToday = snap(
      name: 'Today',
      lastUsedAt: DateTime(2026, 11, 14, 0, 0),
    );
    final usedYesterday = snap(
      name: 'Yesterday',
      lastUsedAt: DateTime(2026, 11, 13, 23, 59),
    );
    final r = pick([usedToday, usedYesterday], null);
    expect(r.picks.map((p) => p.bottle.perfumeName), ['Yesterday']);
  });

  test('two bottles of the same perfume appear once', () {
    final a = snap(perfumeId: 77, name: 'Same', lastUsedAt: daysAgo(30));
    final b = snap(perfumeId: 77, name: 'Same', lastUsedAt: daysAgo(3));
    expect(pick([a, b], null).picks, hasLength(1));
  });

  test('at most three picks, longest idle first', () {
    final bottles = [
      for (final d in [10, 60, 20, 40])
        snap(name: 'P$d', lastUsedAt: daysAgo(d), remainingMl: 50),
    ];
    expect(pick(bottles, null).picks.map((p) => p.bottle.perfumeName), [
      'P60',
      'P40',
      'P20',
    ]);
  });

  test('reasons', () {
    final idle = snap(name: 'Idle', lastUsedAt: daysAgo(21), remainingMl: 50);
    final full = snap(name: 'Full', lastUsedAt: daysAgo(2), remainingMl: 92);
    final fit = snap(
      name: 'Fit',
      accords: ['vanilla'],
      lastUsedAt: daysAgo(2),
      remainingMl: 40,
    );
    final reasons = {
      for (final p in pick([idle, full, fit], null).picks)
        p.bottle.perfumeName: p.reason,
    };
    expect(reasons['Idle'], 'Belum dipakai 3 minggu');
    expect(reasons['Full'], 'Masih 92% — ayo dipakai');
    expect(reasons['Fit'], 'Siap dipakai hari ini');
    expect(
      pick([fit], Occasion.kencan).picks.single.reason,
      'Cocok untuk kencan',
    );
  });

  test('everything already worn today', () {
    final r = pick([snap(lastUsedAt: now)], null);
    expect(r.allUsedToday, isTrue);
    expect(r.picks, isEmpty);
  });

  test('no perfume fits the occasion → fallback to longest idle', () {
    final citrus = snap(
      name: 'Citrus',
      accords: ['citrus'],
      lastUsedAt: daysAgo(30),
    );
    final r = pick([citrus], Occasion.malam);
    expect(r.fallback, isTrue);
    expect(
      r.picks.single.reason,
      'Tidak ada yang pas untuk suasana ini — coba yang lama tak dipakai',
    );
  });

  test('sold and empty bottles are never suggested', () {
    final r = pick([
      snap(status: BottleStatus.sold, lastUsedAt: daysAgo(90)),
      snap(status: BottleStatus.empty, lastUsedAt: daysAgo(90)),
    ], null);
    expect(r.picks, isEmpty);
    expect(r.allUsedToday, isFalse);
  });
}
