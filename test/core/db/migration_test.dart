import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/db/app_database.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/today/data/occasion_repository.dart';
import 'package:parfum_application_1/features/try_list/data/try_repository.dart';
import 'package:parfum_application_1/features/today/domain/occasion.dart';

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  test(
    'upgrading a v1 database keeps data and adds perfume_occasions',
    () async {
      final dir = Directory.systemTemp.createTempSync('migration');
      addTearDown(() => dir.deleteSync(recursive: true));
      final file = File('${dir.path}/parfum.db');

      final v1 = AppDatabase(NativeDatabase(file));
      final collection = CollectionRepository(v1);
      final perfumeId = await collection.addPerfume(
        name: 'Orgsm',
        brand: 'HMNS',
        brandGroup: BrandGroup.lokal,
        accordsOrdered: ['fruity'],
        notes: const {},
      );
      await collection.addBottle(
        perfumeId: perfumeId,
        sizeMl: 100,
        initialMl: 100,
        startedAt: DateTime(2026, 1, 1),
      );
      await v1.customStatement('DROP TABLE perfume_occasions');
      await v1.customStatement('DROP TABLE try_items');
      await v1.customStatement('ALTER TABLE bottles DROP COLUMN kind');
      await v1.customStatement('PRAGMA user_version = 1');
      await v1.close();

      final v2 = AppDatabase(NativeDatabase(file));
      addTearDown(v2.close);
      expect(
        await CollectionRepository(v2).watchBottleSnapshots().first,
        hasLength(1),
      );
      final occasions = OccasionRepository(v2);
      await occasions.setOccasions(perfumeId, {Occasion.malam});
      expect((await occasions.watchAll().first)[perfumeId], {Occasion.malam});
    },
  );

  test('upgrading a v2 database keeps data and adds try_items', () async {
    final dir = Directory.systemTemp.createTempSync('migration3');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/parfum.db');

    final v2 = AppDatabase(NativeDatabase(file));
    final collection = CollectionRepository(v2);
    final perfumeId = await collection.addPerfume(
      name: 'Orgsm',
      brand: 'HMNS',
      brandGroup: BrandGroup.lokal,
      accordsOrdered: ['fruity'],
      notes: const {},
    );
    await OccasionRepository(v2).setOccasions(perfumeId, {Occasion.kencan});
    await v2.customStatement('DROP TABLE try_items');
    await v2.customStatement('ALTER TABLE bottles DROP COLUMN kind');
    await v2.customStatement('PRAGMA user_version = 2');
    await v2.close();

    final v3 = AppDatabase(NativeDatabase(file));
    addTearDown(v3.close);
    expect((await OccasionRepository(v3).watchAll().first)[perfumeId], {
      Occasion.kencan,
    });
    final tries = TryRepository(v3);
    await tries.add(42);
    expect((await tries.watchAll().first).single.catalogId, 42);
  });

  test('upgrading a v4 database makes existing bottles full bottles', () async {
    final dir = Directory.systemTemp.createTempSync('migration5');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/parfum.db');

    final v4 = AppDatabase(NativeDatabase(file));
    final collection = CollectionRepository(v4);
    final perfumeId = await collection.addPerfume(
      name: 'Orgsm',
      brand: 'HMNS',
      brandGroup: BrandGroup.lokal,
      accordsOrdered: ['fruity'],
      notes: const {},
    );
    await collection.addBottle(
      perfumeId: perfumeId,
      sizeMl: 50,
      initialMl: 50,
      startedAt: DateTime(2026, 1, 1),
    );
    await v4.customStatement('ALTER TABLE bottles DROP COLUMN kind');
    await v4.customStatement('PRAGMA user_version = 4');
    await v4.close();

    final v5 = AppDatabase(NativeDatabase(file));
    addTearDown(v5.close);
    final repo = CollectionRepository(v5);
    expect((await repo.watchBottleSnapshots().first).single.kind, BottleKind.full);
    await repo.addBottle(
      perfumeId: perfumeId,
      sizeMl: 2,
      initialMl: 2,
      startedAt: DateTime(2026, 2, 1),
      kind: BottleKind.sample,
    );
    final kinds = (await repo.watchBottleSnapshots().first).map((s) => s.kind);
    expect(kinds, [BottleKind.full, BottleKind.sample]);
  });
}
