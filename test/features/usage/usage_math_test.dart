import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/usage/domain/usage_entry.dart';
import 'package:parfum_application_1/features/usage/domain/usage_math.dart';

UsageEntry _log(double ml, DateTime at, {int sprays = 1}) =>
    UsageEntry(id: 0, sprays: sprays, ml: ml, usedAt: at);

void main() {
  final t0 = DateTime(2026, 1, 1);
  final t1 = DateTime(2026, 2, 1);
  final t2 = DateTime(2026, 3, 1);

  test('spraysToMl multiplies sprays by ml per spray', () {
    expect(spraysToMl(4, 0.1), closeTo(0.4, 1e-9));
  });

  group('computeRemainingMl', () {
    test('subtracts logged ml since baseline', () {
      expect(
        computeRemainingMl(
          baselineMl: 100,
          baselineAt: t0,
          logs: [_log(0.4, t1, sprays: 4)],
        ),
        closeTo(99.6, 1e-9),
      );
    });

    test('never goes below zero', () {
      expect(
        computeRemainingMl(baselineMl: 1, baselineAt: t0, logs: [_log(5, t1)]),
        0,
      );
    });

    test('ignores logs before the baseline (calibration)', () {
      expect(
        computeRemainingMl(baselineMl: 60, baselineAt: t2, logs: [_log(5, t1)]),
        60,
      );
    });

    test('without logs remaining equals baseline', () {
      expect(
        computeRemainingMl(baselineMl: 100, baselineAt: t0, logs: []),
        100,
      );
    });
  });

  group('recalibratedMlPerSpray', () {
    test('divides used ml by sprays since baseline', () {
      expect(
        recalibratedMlPerSpray(
          baselineMl: 100,
          measuredMl: 60,
          spraysSinceBaseline: 200,
        ),
        closeTo(0.2, 1e-9),
      );
    });

    test('returns null without sprays', () {
      expect(
        recalibratedMlPerSpray(
          baselineMl: 100,
          measuredMl: 60,
          spraysSinceBaseline: 0,
        ),
        isNull,
      );
    });

    test('returns null when measured is not below baseline', () {
      expect(
        recalibratedMlPerSpray(
          baselineMl: 50,
          measuredMl: 60,
          spraysSinceBaseline: 10,
        ),
        isNull,
      );
    });
  });
}
