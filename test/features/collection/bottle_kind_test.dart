import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/db/app_database.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/backup/data/backup_service.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/collection/domain/collection_grouping.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/finance/data/finance_repository.dart';
import 'package:parfum_application_1/features/finance/domain/cost_per_use.dart';
import 'package:parfum_application_1/features/finance/domain/finance_summary.dart';
import 'package:parfum_application_1/features/home/domain/home_logic.dart';
import 'package:parfum_application_1/features/insights/domain/idle_bottles.dart';
import 'package:parfum_application_1/features/today/domain/today_picker.dart';
import 'package:parfum_application_1/features/try_list/data/try_repository.dart';
import 'package:parfum_application_1/features/try_list/domain/sample_decision.dart';
import 'package:parfum_application_1/features/try_list/domain/try_item.dart';
import 'package:parfum_application_1/features/try_list/ui/sample_decision_card.dart';

import '../../helpers/snapshots.dart';

TryItem _item(int catalogId, {TryVerdict? verdict}) => TryItem(
  id: catalogId,
  catalogId: catalogId,
  addedAt: DateTime(2026),
  verdict: verdict,
);

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  test('BottleKind.fromName falls back to full for unknown values', () {
    expect(BottleKind.fromName('sample'), BottleKind.sample);
    expect(BottleKind.fromName('decant'), BottleKind.decant);
    expect(BottleKind.fromName('???'), BottleKind.full);
  });

  group('database and backup', () {
    Future<(AppDatabase, int)> seeded() async {
      final db = AppDatabase(NativeDatabase.memory());
      final repo = CollectionRepository(db);
      final perfumeId = await repo.addPerfume(
        name: 'Orgsm',
        brand: 'HMNS',
        brandGroup: BrandGroup.lokal,
        accordsOrdered: ['fruity'],
        notes: const {},
      );
      await repo.addBottle(
        perfumeId: perfumeId,
        sizeMl: 50,
        initialMl: 50,
        startedAt: DateTime(2026, 1, 1),
        purchasePrice: 500000,
      );
      await repo.addBottle(
        perfumeId: perfumeId,
        sizeMl: 2,
        initialMl: 2,
        startedAt: DateTime(2026, 2, 1),
        purchasePrice: 20000,
        kind: BottleKind.sample,
      );
      return (db, perfumeId);
    }

    test('kind survives export then import', () async {
      final (db, _) = await seeded();
      addTearDown(db.close);
      final json = await BackupService(db).exportJson();
      final target = AppDatabase(NativeDatabase.memory());
      addTearDown(target.close);
      await BackupService(target).importJson(json);
      final kinds = (await CollectionRepository(
        target,
      ).watchBottleSnapshots().first).map((s) => s.kind);
      expect(kinds, [BottleKind.full, BottleKind.sample]);
    });

    test('a backup from before kind existed imports as full bottles', () async {
      final (db, _) = await seeded();
      addTearDown(db.close);
      final data =
          jsonDecode(await BackupService(db).exportJson())
              as Map<String, dynamic>;
      data['schemaVersion'] = 4;
      for (final row in (data['tables'] as Map)['bottles'] as List) {
        (row as Map).remove('kind');
      }
      final target = AppDatabase(NativeDatabase.memory());
      addTearDown(target.close);
      await BackupService(target).importJson(jsonEncode(data));
      final kinds = (await CollectionRepository(
        target,
      ).watchBottleSnapshots().first).map((s) => s.kind);
      expect(kinds, [BottleKind.full, BottleKind.full]);
    });

    test('small purchases are kept apart from full purchases', () async {
      final (db, _) = await seeded();
      addTearDown(db.close);
      final finance = FinanceRepository(db, CollectionRepository(db));
      expect((await finance.watchPurchases().first).single.price, 500000);
      expect((await finance.watchSmallPurchases().first).single.price, 20000);
    });

    test('a sample decision is stored in the try list', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final tries = TryRepository(db);
      await tries.decide(9, TryVerdict.like);
      await tries.decide(9, TryVerdict.meh);
      await tries.markBoughtByCatalog(9);
      final item = (await tries.watchAll().first).single;
      expect(item.catalogId, 9);
      expect(item.verdict, TryVerdict.meh);
      expect(item.boughtAt, isNotNull);
    });
  });

  group('collection and money', () {
    test('small-only filter keeps only samples and decants', () {
      final full = snap(perfumeId: 1);
      final sample = snap(perfumeId: 2, kind: BottleKind.sample);
      final groups = groupByPerfume(
        [full, sample],
        active: true,
        smallOnly: true,
      );
      expect(groups.map((g) => g.perfumeId), [2]);
      expect(groupByPerfume([full, sample], active: true), hasLength(2));
    });

    test('cost per use ignores samples', () {
      final sample = snap(
        bottleId: 1,
        purchasePrice: 20000,
        kind: BottleKind.sample,
      );
      final full = snap(bottleId: 2, purchasePrice: 500000);
      expect(
        costPerUse([sample, full], const []).map((r) => r.bottle.bottleId),
        [2],
      );
    });

    test('summarizeSmall gives spend and price per ml', () {
      final s = summarizeSmall(2, 7, [
        PurchaseRecord(
          bottleId: 1,
          label: 'a',
          price: 30000,
          date: DateTime(2026),
          sizeMl: 2,
        ),
        PurchaseRecord(
          bottleId: 2,
          label: 'b',
          price: 90000,
          date: DateTime(2026),
          sizeMl: 5,
        ),
      ]);
      expect(s.totalSpent, 120000);
      expect(s.pricePerMl, closeTo(120000 / 7, 1e-9));
      expect(summarizeSmall(1, 2, const []).pricePerMl, isNull);
    });

    test('samples never count as idle or almost empty', () {
      final now = DateTime(2026, 11, 14);
      final sample = snap(
        kind: BottleKind.sample,
        sizeMl: 2,
        remainingMl: 0.2,
        lastUsedAt: DateTime(2026, 1, 1),
      );
      expect(findIdleBottles([sample], now: now, idleMonths: 3), isEmpty);
      expect(almostEmpty([sample], const {}), isEmpty);
    });
  });

  group('today picker', () {
    final now = DateTime(2026, 11, 14, 0, 1);

    TodayResult pick(List<BottleSnapshot> bottles) => pickForToday(
      bottles: bottles,
      userChoices: const {},
      occasion: null,
      now: now,
    );

    test('a nearly empty sample outranks an otherwise equal full bottle', () {
      final last = now.subtract(const Duration(days: 5));
      final full = snap(name: 'Full', lastUsedAt: last, remainingMl: 30);
      final sample = snap(
        name: 'Sample',
        kind: BottleKind.sample,
        sizeMl: 100,
        remainingMl: 30,
        lastUsedAt: last,
      );
      expect(pick([full, sample]).picks.first.bottle.perfumeName, 'Sample');
    });

    test('reason asks to finish the sample first', () {
      final sample = snap(
        name: 'Sample',
        kind: BottleKind.sample,
        sizeMl: 2,
        remainingMl: 0.8,
        lastUsedAt: now.subtract(const Duration(days: 3)),
      );
      expect(
        pick([sample]).picks.single.reason,
        'Sampel tinggal 40%, habiskan dulu',
      );
    });
  });

  group('sample decision', () {
    test('appears for a low or empty sample without a verdict', () {
      final low = snap(
        perfumeId: 1,
        catalogId: 10,
        kind: BottleKind.sample,
        sizeMl: 2,
        remainingMl: 0.4,
      );
      final empty = snap(
        perfumeId: 2,
        catalogId: 11,
        kind: BottleKind.decant,
        sizeMl: 5,
        remainingMl: 0,
        status: BottleStatus.empty,
      );
      final plenty = snap(
        perfumeId: 3,
        catalogId: 12,
        kind: BottleKind.sample,
        sizeMl: 2,
        remainingMl: 1.5,
      );
      final full = snap(perfumeId: 4, catalogId: 13, remainingMl: 5);
      final noCatalog = snap(
        perfumeId: 5,
        kind: BottleKind.sample,
        sizeMl: 2,
        remainingMl: 0.1,
      );
      final pending = pendingSampleDecisions([
        low,
        empty,
        plenty,
        full,
        noCatalog,
      ], const []);
      expect(pending.map((b) => b.perfumeId), [1, 2]);
    });

    test('hidden once the perfume has a verdict', () {
      final low = snap(
        perfumeId: 1,
        catalogId: 10,
        kind: BottleKind.sample,
        sizeMl: 2,
        remainingMl: 0.4,
      );
      expect(
        pendingSampleDecisions([low], [_item(10, verdict: TryVerdict.like)]),
        isEmpty,
      );
      expect(pendingSampleDecisions([low], [_item(10)]), hasLength(1));
    });

    test('one card per perfume', () {
      final a = snap(
        perfumeId: 1,
        catalogId: 10,
        kind: BottleKind.sample,
        sizeMl: 2,
        remainingMl: 0.4,
      );
      final b = snap(
        perfumeId: 1,
        catalogId: 10,
        kind: BottleKind.decant,
        sizeMl: 5,
        remainingMl: 1,
      );
      expect(pendingSampleDecisions([a, b], const []), hasLength(1));
    });

    test('price comparison needs the catalog price', () {
      expect(
        priceComparison(
          sampleSizeMl: 2,
          samplePrice: 30000,
          fullPrice: null,
          fullSizeMl: 100,
        ),
        isNull,
      );
      final both = priceComparison(
        sampleSizeMl: 2,
        samplePrice: 30000,
        fullPrice: 1000000,
        fullSizeMl: 100,
      );
      expect(both, contains('Sampel'));
      expect(both, contains('Botol penuh'));
      final fullOnly = priceComparison(
        sampleSizeMl: 2,
        samplePrice: null,
        fullPrice: 1000000,
        fullSizeMl: 100,
      );
      expect(fullOnly, startsWith('Botol penuh'));
    });
  });
}
