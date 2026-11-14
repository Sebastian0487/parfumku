import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/finance/domain/finance_summary.dart';
import 'package:parfum_application_1/features/insights/domain/scent_dna.dart';
import 'package:parfum_application_1/features/recap/domain/recap.dart';
import 'package:parfum_application_1/features/try_list/domain/try_item.dart';
import 'package:parfum_application_1/features/usage/domain/usage_entry.dart';

import '../../helpers/snapshots.dart';

UsageEntryWithBottle _use(int bottle, int perfume, DateTime at, int sprays) =>
    UsageEntryWithBottle(
      entry: UsageEntry(id: 0, sprays: sprays, ml: sprays * 0.1, usedAt: at),
      bottleId: bottle,
      perfumeId: perfume,
    );

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  group('RecapPeriod', () {
    test('month boundaries are calendar dates', () {
      final oct = RecapPeriod.month(2026, 10);
      expect(oct.contains(DateTime(2026, 10, 31, 23, 59)), isTrue);
      expect(oct.contains(DateTime(2026, 11, 1)), isFalse);
      expect(oct.contains(DateTime(2026, 10, 1)), isTrue);
      final feb = RecapPeriod.month(2028, 2);
      expect(feb.end.difference(feb.start).inDays, 29);
    });

    test('previous and labels', () {
      expect(RecapPeriod.month(2027, 1).previous, RecapPeriod.month(2026, 12));
      expect(RecapPeriod.year(2026).previous, RecapPeriod.year(2025));
      expect(RecapPeriod.month(2026, 10).label, 'Oktober 2026');
      expect(RecapPeriod.year(2026).label, '2026');
    });
  });

  group('buildRecap', () {
    final vanillaA = snap(
      bottleId: 1,
      perfumeId: 1,
      name: 'Vanila',
      accords: ['vanilla'],
    );
    final citrus = snap(
      bottleId: 2,
      perfumeId: 2,
      name: 'Citrus',
      accords: ['citrus'],
    );
    final vanillaB = snap(
      bottleId: 3,
      perfumeId: 1,
      name: 'Vanila',
      accords: ['vanilla'],
    );
    final usage = [
      _use(1, 1, DateTime(2026, 9, 30, 21), 5),
      _use(1, 1, DateTime(2026, 10, 1, 21), 3),
      _use(3, 1, DateTime(2026, 10, 2, 22), 2),
      _use(2, 2, DateTime(2026, 10, 2, 10), 1),
      _use(2, 2, DateTime(2026, 11, 1, 0, 0), 4),
    ];

    Recap recap(
      RecapPeriod period, {
      DateTime? now,
      List<BottleSnapshot>? bottles,
      List<PurchaseRecord> purchases = const [],
      List<SaleRecord> sales = const [],
      List<TryItem> tries = const [],
    }) => buildRecap(
      period: period,
      bottles: bottles ?? [vanillaA, citrus, vanillaB],
      usage: usage,
      purchases: purchases,
      sales: sales,
      tries: tries,
      now: now ?? DateTime(2026, 11, 14, 10),
    );

    test('totals, days worn and streak stay inside the period', () {
      final r = recap(RecapPeriod.month(2026, 10));
      expect(r.sprays, 6);
      expect(r.ml, closeTo(0.6, 1e-9));
      expect(r.daysWorn, 2);
      expect(r.totalDays, 31);
      expect(r.longestStreak, 2);
      expect(r.hasUsage, isTrue);
    });

    test('two bottles of one perfume make one champion', () {
      final r = recap(RecapPeriod.month(2026, 10));
      expect(r.top.map((t) => t.bottle.perfumeName), ['Vanila', 'Citrus']);
      expect(r.top.first.ml, closeTo(0.5, 1e-9));
      expect(r.top.first.sprays, 5);
    });

    test('aroma and habit', () {
      final r = recap(RecapPeriod.month(2026, 10));
      expect(r.topFamily, ScentFamily.manis);
      expect(r.wearTime, WearTime.malam);
      expect(r.aromaSentence, contains('malam hari'));
    });

    test('running period counts only days so far', () {
      final r = recap(
        RecapPeriod.month(2026, 11),
        now: DateTime(2026, 11, 14, 10),
      );
      expect(r.totalDays, 14);
      expect(r.sprays, 4);
    });

    test('a year adds up all months', () {
      expect(recap(RecapPeriod.year(2026)).sprays, 15);
    });

    test('collection, money and adventure', () {
      final r = recap(
        RecapPeriod.month(2026, 10),
        bottles: [
          vanillaA,
          citrus,
          snap(
            bottleId: 3,
            perfumeId: 1,
            accords: ['vanilla'],
            purchaseDate: DateTime(2026, 10, 5),
          ),
          snap(
            bottleId: 4,
            status: BottleStatus.empty,
            lastUsedAt: DateTime(2026, 10, 20),
          ),
          snap(
            bottleId: 5,
            status: BottleStatus.empty,
            lastUsedAt: DateTime(2026, 9, 20),
          ),
        ],
        purchases: [
          PurchaseRecord(
            bottleId: 3,
            label: 'x',
            price: 300000,
            date: DateTime(2026, 10, 5),
            sizeMl: 50,
          ),
          PurchaseRecord(
            bottleId: 9,
            label: 'y',
            price: 999,
            date: DateTime(2026, 9, 5),
            sizeMl: 50,
          ),
        ],
        sales: [
          SaleRecord(
            bottleId: 7,
            label: 'z',
            price: 100000,
            date: DateTime(2026, 10, 9),
            remainingMlAtSale: 40,
          ),
        ],
        tries: [
          TryItem(
            id: 1,
            catalogId: 1,
            addedAt: DateTime(2026, 9, 1),
            verdict: TryVerdict.like,
            triedAt: DateTime(2026, 10, 3),
          ),
          TryItem(
            id: 2,
            catalogId: 2,
            addedAt: DateTime(2026, 9, 1),
            verdict: TryVerdict.dislike,
            triedAt: DateTime(2026, 10, 4),
          ),
          TryItem(id: 3, catalogId: 3, addedAt: DateTime(2026, 9, 1)),
        ],
      );
      expect(r.bought, 1);
      expect(r.emptied, 1);
      expect(r.sold, 1);
      expect(r.spent, 300000);
      expect(r.earned, 100000);
      expect(r.net, 200000);
      expect(r.tried, 2);
      expect(r.liked, 1);
      expect(recapCards(r), contains(RecapCard.money));
      expect(recapCards(r), contains(RecapCard.adventure));
    });

    test('recapCards skips empty cards', () {
      final cards = recapCards(recap(RecapPeriod.month(2026, 10)));
      expect(cards.first, RecapCard.opening);
      expect(cards.last, RecapCard.closing);
      expect(
        cards,
        containsAll([RecapCard.total, RecapCard.streak, RecapCard.champions]),
      );
      expect(cards, isNot(contains(RecapCard.money)));
      expect(cards, isNot(contains(RecapCard.collection)));
      expect(cards, isNot(contains(RecapCard.adventure)));
    });

    test('no usage in the period → no cards', () {
      expect(recapCards(recap(RecapPeriod.month(2026, 8))), isEmpty);
    });
  });

  test('homeRecapOffer', () {
    final early = homeRecapOffer(DateTime(2026, 12, 3));
    expect(early.period, RecapPeriod.month(2026, 11));
    expect(early.ready, isTrue);
    final later = homeRecapOffer(DateTime(2026, 12, 8));
    expect(later.period, RecapPeriod.month(2026, 12));
    expect(later.ready, isFalse);
    expect(
      homeRecapOffer(DateTime(2027, 1, 2)).period,
      RecapPeriod.month(2026, 12),
    );
  });
}
