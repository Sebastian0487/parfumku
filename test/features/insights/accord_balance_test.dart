import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/insights/domain/accord_balance.dart';

import '../../helpers/snapshots.dart';

void main() {
  test('flags a main accord with ≥30% share and ≥70% average remaining', () {
    final bottles = [
      snap(accords: ['citrus', 'fresh'], remainingMl: 85),
      snap(accords: ['citrus'], remainingMl: 80),
      snap(accords: ['woody']),
      snap(accords: ['sweet', 'vanilla']),
      snap(accords: ['floral']),
    ];
    final result = findSurplusAccords(bottles);
    expect(result, hasLength(1));
    final citrus = result.single;
    expect(citrus.accord, 'citrus');
    expect(citrus.bottleCount, 2);
    expect(citrus.share, closeTo(0.4, 1e-9));
    expect(citrus.avgRemainingFraction, closeTo(0.825, 1e-9));
    expect(citrus.suggestedAccords, hasLength(2));
    expect(citrus.suggestedAccords, isNot(contains('citrus')));
    expect(citrus.suggestedAccords, ['aromatic', 'fresh spicy']);
  });

  test('half-used accord is not flagged', () {
    final bottles = [
      snap(accords: ['citrus'], remainingMl: 50),
      snap(accords: ['citrus'], remainingMl: 50),
      snap(accords: ['woody']),
      snap(accords: ['sweet']),
      snap(accords: ['floral']),
    ];
    expect(findSurplusAccords(bottles), isEmpty);
  });

  test('fewer than 3 active bottles → no advice', () {
    expect(
      findSurplusAccords([
        snap(accords: ['citrus']),
        snap(accords: ['citrus']),
      ]),
      isEmpty,
    );
  });

  test('sold and empty bottles are ignored', () {
    final bottles = [
      snap(accords: ['citrus'], status: BottleStatus.sold),
      snap(accords: ['citrus'], status: BottleStatus.empty),
      snap(accords: ['citrus']),
      snap(accords: ['woody']),
      snap(accords: ['sweet']),
      snap(accords: ['floral']),
    ];
    expect(findSurplusAccords(bottles), isEmpty);
  });

  test('accordShares uses main accords of active bottles', () {
    final shares = accordShares([
      snap(accords: ['citrus']),
      snap(accords: ['citrus']),
      snap(accords: ['woody']),
      snap(accords: ['oud'], status: BottleStatus.sold),
      snap(accords: const []),
    ]);
    expect(shares['citrus'], closeTo(2 / 3, 1e-9));
    expect(shares['woody'], closeTo(1 / 3, 1e-9));
    expect(shares.containsKey('oud'), isFalse);
  });
}
