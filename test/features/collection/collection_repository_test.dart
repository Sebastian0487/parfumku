import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/db/app_database.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/settings/data/settings_repository.dart';
import 'package:parfum_application_1/features/usage/data/usage_repository.dart';

void main() {
  late AppDatabase db;
  late CollectionRepository collection;
  late UsageRepository usage;
  late int bottleId;
  late int perfumeId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    collection = CollectionRepository(db);
    usage = UsageRepository(db);
    perfumeId = await collection.addPerfume(
      name: 'Sauvage',
      brand: 'Dior',
      catalogId: 7,
      brandGroup: BrandGroup.designer,
      accordsOrdered: ['citrus', 'aromatic'],
      notes: {
        NoteLayer.top: ['bergamot'],
      },
    );
    bottleId = await collection.addBottle(
      perfumeId: perfumeId,
      sizeMl: 100,
      initialMl: 100,
      startedAt: DateTime(2026, 1, 1),
      purchasePrice: 1500000,
    );
  });

  tearDown(() => db.close());

  Future<BottleSnapshot> snapshot() async =>
      (await collection.watchBottleSnapshots().first).single;

  test('new bottle has full remaining and no usage', () async {
    final s = await snapshot();
    expect(s.remainingMl, 100);
    expect(s.mlPerSpray, 0.1);
    expect(s.lastUsedAt, isNull);
    expect(s.status, BottleStatus.active);
    expect(s.catalogId, 7);
    expect(s.accords, [
      const AccordWeight('citrus', 1.0),
      const AccordWeight('aromatic', 0.8),
    ]);
    expect(s.notes[NoteLayer.top], ['bergamot']);
  });

  test('logging 4 sprays leaves 99.6 ml', () async {
    await usage.logSprays(bottleId, 4, at: DateTime(2026, 2, 1));
    final s = await snapshot();
    expect(s.remainingMl, closeTo(99.6, 1e-9));
    expect(s.lastUsedAt, DateTime(2026, 2, 1));
  });

  test('deleting a log restores remaining', () async {
    await usage.logSprays(bottleId, 4, at: DateTime(2026, 2, 1));
    final logs = await collection.watchUsage(bottleId).first;
    await usage.deleteLog(logs.single.id);
    final s = await snapshot();
    expect(s.remainingMl, 100);
    expect(s.lastUsedAt, isNull);
  });

  test('calibration sets remaining and recomputes ml per spray', () async {
    await usage.logSprays(bottleId, 200, at: DateTime(2026, 2, 1));
    await usage.calibrate(bottleId, 60);
    final s = await snapshot();
    expect(s.remainingMl, closeTo(60, 1e-9));
    expect(s.mlPerSpray, closeTo(0.2, 1e-9));
  });

  test('calibration without sprays keeps ml per spray', () async {
    await usage.calibrate(bottleId, 90);
    final s = await snapshot();
    expect(s.remainingMl, 90);
    expect(s.mlPerSpray, 0.1);
  });

  test('watchUsageSince returns entries with bottle and perfume ids', () async {
    await usage.logSprays(bottleId, 3, at: DateTime(2026, 2, 1));
    await usage.logSprays(bottleId, 2, at: DateTime(2025, 2, 1));
    final recent = await collection
        .watchUsageSince(DateTime(2026, 1, 15))
        .first;
    expect(recent, hasLength(1));
    expect(recent.single.bottleId, bottleId);
    expect(recent.single.perfumeId, perfumeId);
  });

  test('status and ignoreUntil are persisted', () async {
    await collection.setStatus(bottleId, BottleStatus.empty);
    await collection.ignoreUntil(bottleId, DateTime(2027, 1, 1));
    final s = await snapshot();
    expect(s.status, BottleStatus.empty);
    expect(s.ignoredUntil, DateTime(2027, 1, 1));
  });

  test('deletePerfume removes its bottles and logs', () async {
    await usage.logSprays(bottleId, 3);
    await collection.deletePerfume(perfumeId);
    expect(await collection.watchBottleSnapshots().first, isEmpty);
  });

  test('settings defaults and updates', () async {
    final settings = SettingsRepository(db);
    expect(await settings.watchFavoriteGroups().first, {
      BrandGroup.lokal,
      BrandGroup.timurTengah,
    });
    expect(await settings.watchIdleMonths().first, 6);
    await settings.setFavoriteGroups({BrandGroup.niche});
    await settings.setIdleMonths(12);
    expect(await settings.watchFavoriteGroups().first, {BrandGroup.niche});
    expect(await settings.watchIdleMonths().first, 12);
  });
}
