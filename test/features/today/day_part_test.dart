import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/today/domain/day_part.dart';
import 'package:parfum_application_1/features/today/domain/occasion.dart';
import 'package:parfum_application_1/features/today/domain/today_picker.dart';

import '../../helpers/snapshots.dart';

void main() {
  DateTime at(int hour) => DateTime(2026, 11, 14, hour);

  test('day parts follow the clock', () {
    expect(dayPartOf(at(5)), DayPart.siang);
    expect(dayPartOf(at(15)), DayPart.siang);
    expect(dayPartOf(at(16)), DayPart.sore);
    expect(dayPartOf(at(18)), DayPart.sore);
    expect(dayPartOf(at(19)), DayPart.malam);
    expect(dayPartOf(at(3)), DayPart.malam);
  });

  test('affinity uses catalog seasons first', () {
    const seasons = (winter: 0.05, spring: 0.25, summer: 0.6, autumn: 0.1);
    expect(dayAffinity(DayPart.siang, seasons, const []), closeTo(0.85, 1e-9));
    expect(dayAffinity(DayPart.malam, seasons, const []), closeTo(0.15, 1e-9));
    expect(dayAffinity(DayPart.sore, seasons, const []), isNull);
  });

  test('without seasons it falls back to the scent family of the accords', () {
    final fresh = rankedAccords(['citrus', 'aquatic']);
    final warm = rankedAccords(['vanilla', 'amber']);
    expect(dayAffinity(DayPart.siang, null, fresh), closeTo(1, 1e-9));
    expect(dayAffinity(DayPart.malam, null, fresh), closeTo(0, 1e-9));
    expect(dayAffinity(DayPart.malam, null, warm), closeTo(1, 1e-9));
  });

  test('no data at all gives no affinity', () {
    expect(dayAffinity(DayPart.siang, null, const []), isNull);
  });

  group('pickForToday with a day part', () {
    final now = DateTime(2026, 11, 14, 13);
    final fresh = snap(name: 'Segar', accords: ['citrus'], remainingMl: 50);
    final warm = snap(name: 'Hangat', accords: ['vanilla'], remainingMl: 50);

    List<String> order(DayPart? part, DateTime t) => pickForToday(
      bottles: [warm, fresh],
      userChoices: const {},
      occasion: null,
      now: t,
      dayPart: part,
    ).picks.map((p) => p.bottle.perfumeName).toList();

    test('daytime puts the fresh perfume first, night the warm one', () {
      expect(order(DayPart.siang, now).first, 'Segar');
      expect(order(DayPart.malam, now).first, 'Hangat');
    });

    test('nothing is removed because of the time', () {
      expect(order(DayPart.siang, now), hasLength(2));
    });

    // Dipakai 2 hari lalu, sisa 50%: alasan "belum dipakai" dan "masih penuh"
    // tidak berlaku.
    final recent = snap(
      name: 'Segar',
      accords: ['citrus'],
      remainingMl: 50,
      lastUsedAt: DateTime(2026, 11, 12),
    );

    test('the reason mentions the time when it fits', () {
      final r = pickForToday(
        bottles: [recent],
        userChoices: const {},
        occasion: Occasion.kerja,
        now: now,
        dayPart: DayPart.siang,
      );
      expect(r.picks.single.reason, 'Pas untuk siang hari');
    });

    test('without a day part the old behaviour is unchanged', () {
      final r = pickForToday(
        bottles: [recent],
        userChoices: const {},
        occasion: null,
        now: now,
      );
      expect(r.picks.single.reason, 'Siap dipakai hari ini');
    });
  });
}
