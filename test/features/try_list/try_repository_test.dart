import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/db/app_database.dart';
import 'package:parfum_application_1/features/try_list/data/try_repository.dart';
import 'package:parfum_application_1/features/try_list/domain/try_item.dart';

void main() {
  late AppDatabase db;
  late TryRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = TryRepository(db);
  });
  tearDown(() => db.close());

  Future<TryItem> only() async => (await repo.watchAll().first).single;

  test('adding the same perfume twice keeps one item', () async {
    await repo.add(5);
    await repo.add(5);
    final item = await only();
    expect(item.catalogId, 5);
    expect(item.verdict, isNull);
    expect(item.triedAt, isNull);
  });

  test('setVerdict records verdict, note and tried date', () async {
    await repo.add(5);
    final id = (await only()).id;
    await repo.setVerdict(id, TryVerdict.like, note: 'lembut');
    final liked = await only();
    expect(liked.verdict, TryVerdict.like);
    expect(liked.note, 'lembut');
    expect(liked.triedAt, isNotNull);

    await repo.setVerdict(id, null);
    final reset = await only();
    expect(reset.verdict, isNull);
    expect(reset.triedAt, isNull);
  });

  test('markBought and remove', () async {
    await repo.add(5);
    final id = (await only()).id;
    await repo.markBought(id);
    expect((await only()).boughtAt, isNotNull);
    await repo.remove(id);
    expect(await repo.watchAll().first, isEmpty);
  });

  test('newest first', () async {
    await repo.add(1);
    await Future<void>.delayed(const Duration(milliseconds: 5));
    await repo.add(2);
    expect((await repo.watchAll().first).map((i) => i.catalogId), [2, 1]);
  });
}
