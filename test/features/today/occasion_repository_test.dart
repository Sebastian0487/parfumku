import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/db/app_database.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/today/data/occasion_repository.dart';
import 'package:parfum_application_1/features/today/domain/occasion.dart';

void main() {
  late AppDatabase db;
  late OccasionRepository repo;
  late int perfumeId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = OccasionRepository(db);
    perfumeId = await CollectionRepository(db).addPerfume(
      name: 'Khamrah',
      brand: 'Lattafa',
      brandGroup: BrandGroup.timurTengah,
      accordsOrdered: ['sweet'],
      notes: const {},
    );
  });
  tearDown(() => db.close());

  test('stores and replaces the user choice', () async {
    await repo.setOccasions(perfumeId, {Occasion.kencan, Occasion.malam});
    expect((await repo.watchAll().first)[perfumeId], {
      Occasion.kencan,
      Occasion.malam,
    });
    await repo.setOccasions(perfumeId, {Occasion.kerja});
    expect((await repo.watchAll().first)[perfumeId], {Occasion.kerja});
  });

  test('an empty set returns the perfume to automatic', () async {
    await repo.setOccasions(perfumeId, {Occasion.kencan});
    await repo.setOccasions(perfumeId, {});
    expect((await repo.watchAll().first).containsKey(perfumeId), isFalse);
  });

  test('deleting the perfume removes its occasions', () async {
    await repo.setOccasions(perfumeId, {Occasion.kencan});
    await CollectionRepository(db).deletePerfume(perfumeId);
    expect(await repo.watchAll().first, isEmpty);
  });
}
