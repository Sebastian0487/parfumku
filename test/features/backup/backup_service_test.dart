import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/db/app_database.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/backup/data/backup_service.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/finance/data/finance_repository.dart';
import 'package:parfum_application_1/features/settings/data/settings_repository.dart';
import 'package:parfum_application_1/features/today/data/occasion_repository.dart';
import 'package:parfum_application_1/features/today/domain/occasion.dart';
import 'package:parfum_application_1/features/try_list/data/try_repository.dart';
import 'package:parfum_application_1/features/try_list/domain/try_item.dart';
import 'package:parfum_application_1/features/usage/data/usage_repository.dart';

Future<AppDatabase> _seeded() async {
  final db = AppDatabase(NativeDatabase.memory());
  final collection = CollectionRepository(db);
  final perfumeId = await collection.addPerfume(
    name: 'Orgsm',
    brand: 'HMNS',
    brandGroup: BrandGroup.lokal,
    accordsOrdered: ['fruity', 'floral'],
    notes: const {
      NoteLayer.top: ['red apple'],
    },
  );
  final bottleId = await collection.addBottle(
    perfumeId: perfumeId,
    sizeMl: 100,
    initialMl: 100,
    startedAt: DateTime(2026, 1, 1),
    purchasePrice: 350000,
  );
  final usage = UsageRepository(db);
  await usage.logSprays(bottleId, 4, at: DateTime(2026, 2, 1));
  await usage.logSprays(bottleId, 6, at: DateTime(2026, 3, 1));
  await FinanceRepository(
    db,
    collection,
  ).sellBottle(bottleId, price: 200000, soldAt: DateTime(2026, 10, 1));
  await SettingsRepository(db).setIdleMonths(9);
  return db;
}

Future<List<BottleSnapshot>> _snapshots(AppDatabase db) =>
    CollectionRepository(db).watchBottleSnapshots().first;

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  test(
    'export then import into an empty database restores everything',
    () async {
      final source = await _seeded();
      final json = await BackupService(source).exportJson();

      final target = AppDatabase(NativeDatabase.memory());
      await BackupService(target).importJson(json);

      final before = (await _snapshots(source)).single;
      final after = (await _snapshots(target)).single;
      expect(after.label, before.label);
      expect(after.remainingMl, before.remainingMl);
      expect(after.status, BottleStatus.sold);
      expect(after.accords, before.accords);
      expect(after.notes, before.notes);
      expect(after.purchasePrice, 350000);
      expect(await SettingsRepository(target).watchIdleMonths().first, 9);
      expect(
        await FinanceRepository(
          target,
          CollectionRepository(target),
        ).watchSales().first,
        hasLength(1),
      );

      await source.close();
      await target.close();
    },
  );

  group('schema v2 (perfume occasions)', () {
    late AppDatabase db;
    setUp(() async => db = await _seeded());
    tearDown(() => db.close());

    test('round-trip keeps occasions', () async {
      final perfumeId = (await _snapshots(db)).single.perfumeId;
      await OccasionRepository(db).setOccasions(perfumeId, {Occasion.kencan});
      final json = await BackupService(db).exportJson();
      final target = AppDatabase(NativeDatabase.memory());
      addTearDown(target.close);
      await BackupService(target).importJson(json);
      expect((await OccasionRepository(target).watchAll().first)[perfumeId], {
        Occasion.kencan,
      });
    });

    test('a v1 backup without the occasions table still imports', () async {
      final data =
          jsonDecode(await BackupService(db).exportJson())
              as Map<String, dynamic>;
      data['schemaVersion'] = 1;
      (data['tables'] as Map).remove('perfume_occasions');
      final target = AppDatabase(NativeDatabase.memory());
      addTearDown(target.close);
      await BackupService(target).importJson(jsonEncode(data));
      expect(await _snapshots(target), hasLength(1));
    });

    test('a v2 backup missing the occasions table is rejected', () async {
      final data =
          jsonDecode(await BackupService(db).exportJson())
              as Map<String, dynamic>;
      (data['tables'] as Map).remove('perfume_occasions');
      await expectLater(
        BackupService(db).importJson(jsonEncode(data)),
        throwsA(isA<BackupFormatException>()),
      );
    });
  });

  group('schema v3 (try list)', () {
    late AppDatabase db;
    setUp(() async => db = await _seeded());
    tearDown(() => db.close());

    test('round-trip keeps try items', () async {
      final tries = TryRepository(db);
      await tries.add(7);
      final id = (await tries.watchAll().first).single.id;
      await tries.setVerdict(id, TryVerdict.dislike, note: 'terlalu manis');
      final target = AppDatabase(NativeDatabase.memory());
      addTearDown(target.close);
      await BackupService(
        target,
      ).importJson(await BackupService(db).exportJson());
      final item = (await TryRepository(target).watchAll().first).single;
      expect(item.catalogId, 7);
      expect(item.verdict, TryVerdict.dislike);
      expect(item.note, 'terlalu manis');
    });

    test('a v2 backup without try_items still imports', () async {
      final data =
          jsonDecode(await BackupService(db).exportJson())
              as Map<String, dynamic>;
      data['schemaVersion'] = 2;
      (data['tables'] as Map).remove('try_items');
      final target = AppDatabase(NativeDatabase.memory());
      addTearDown(target.close);
      await BackupService(target).importJson(jsonEncode(data));
      expect(await _snapshots(target), hasLength(1));
    });

    test('a v1 backup without both newer tables still imports', () async {
      final data =
          jsonDecode(await BackupService(db).exportJson())
              as Map<String, dynamic>;
      data['schemaVersion'] = 1;
      (data['tables'] as Map)
        ..remove('try_items')
        ..remove('perfume_occasions');
      final target = AppDatabase(NativeDatabase.memory());
      addTearDown(target.close);
      await BackupService(target).importJson(jsonEncode(data));
      expect(await _snapshots(target), hasLength(1));
    });

    test('a v3 backup missing try_items is rejected', () async {
      final data =
          jsonDecode(await BackupService(db).exportJson())
              as Map<String, dynamic>;
      (data['tables'] as Map).remove('try_items');
      await expectLater(
        BackupService(db).importJson(jsonEncode(data)),
        throwsA(isA<BackupFormatException>()),
      );
    });
  });

  group('rejects bad files without touching existing data', () {
    late AppDatabase db;
    setUp(() async => db = await _seeded());
    tearDown(() => db.close());

    Future<void> expectRejected(String json) async {
      await expectLater(
        BackupService(db).importJson(json),
        throwsA(isA<BackupFormatException>()),
      );
      expect(await _snapshots(db), hasLength(1));
    }

    test('not json', () => expectRejected('bukan json'));

    test('newer schema', () async {
      final data =
          jsonDecode(await BackupService(db).exportJson())
              as Map<String, dynamic>;
      data['schemaVersion'] = 99;
      await expectRejected(jsonEncode(data));
    });

    test('other app', () async {
      final data =
          jsonDecode(await BackupService(db).exportJson())
              as Map<String, dynamic>;
      data['app'] = 'lain';
      await expectRejected(jsonEncode(data));
    });

    test('missing table', () async {
      final data =
          jsonDecode(await BackupService(db).exportJson())
              as Map<String, dynamic>;
      (data['tables'] as Map).remove('bottles');
      await expectRejected(jsonEncode(data));
    });

    test('broken row', () async {
      final data =
          jsonDecode(await BackupService(db).exportJson())
              as Map<String, dynamic>;
      ((data['tables'] as Map)['bottles'] as List).add({'id': 'x'});
      await expectRejected(jsonEncode(data));
    });
  });
}
