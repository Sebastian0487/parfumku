import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/db/app_database.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/home_widget/data/widget_tap_handler.dart';
import 'package:parfum_application_1/features/home_widget/domain/widget_rows.dart';

void main() {
  late AppDatabase db;
  late CollectionRepository collection;
  late int bottleId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    collection = CollectionRepository(db);
    final perfumeId = await collection.addPerfume(
      name: 'Orgsm',
      brand: 'HMNS',
      brandGroup: BrandGroup.lokal,
      accordsOrdered: ['fruity'],
      notes: const {},
    );
    bottleId = await collection.addBottle(
      perfumeId: perfumeId,
      sizeMl: 100,
      initialMl: 100,
      startedAt: DateTime(2026, 1, 1),
    );
  });
  tearDown(() => db.close());

  Future<List<int>> sprays() async => [
    for (final u in await collection.watchUsage(bottleId).first) u.sprays,
  ];

  test('a tap on an active bottle logs one spray', () async {
    expect(await handleWidgetTap(sprayUri(bottleId), db), isTrue);
    expect(await sprays(), [1]);
  });

  test('a tap on an empty bottle logs nothing', () async {
    await collection.setStatus(bottleId, BottleStatus.empty);
    expect(await handleWidgetTap(sprayUri(bottleId), db), isFalse);
    expect(await sprays(), isEmpty);
  });

  test('unknown bottle or broken uri logs nothing', () async {
    expect(await handleWidgetTap(sprayUri(99999), db), isFalse);
    expect(await handleWidgetTap(Uri.parse('parfumku://nope'), db), isFalse);
    expect(await handleWidgetTap(null, db), isFalse);
    expect(await sprays(), isEmpty);
  });
}
