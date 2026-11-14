import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../domain/try_item.dart';

class TryRepository {
  TryRepository(this._db);

  final AppDatabase _db;

  Stream<List<TryItem>> watchAll() =>
      (_db.select(_db.tryItems)..orderBy([
            (t) => OrderingTerm.desc(t.addedAt),
            (t) => OrderingTerm.desc(t.id),
          ]))
          .watch()
          .map((rows) => rows.map(_toItem).toList());

  Future<void> add(int catalogId) => _db
      .into(_db.tryItems)
      .insert(
        TryItemsCompanion.insert(catalogId: catalogId, addedAt: DateTime.now()),
        mode: InsertMode.insertOrIgnore,
      );

  Future<void> setVerdict(int id, TryVerdict? verdict, {String? note}) async {
    final current = await (_db.select(
      _db.tryItems,
    )..where((t) => t.id.equals(id))).getSingle();
    await (_db.update(_db.tryItems)..where((t) => t.id.equals(id))).write(
      TryItemsCompanion(
        verdict: Value(verdict?.name),
        note: Value(note),
        triedAt: Value(
          verdict == null ? null : current.triedAt ?? DateTime.now(),
        ),
      ),
    );
  }

  Future<void> markBought(int id) =>
      (_db.update(_db.tryItems)..where((t) => t.id.equals(id))).write(
        TryItemsCompanion(boughtAt: Value(DateTime.now())),
      );

  Future<void> remove(int id) =>
      (_db.delete(_db.tryItems)..where((t) => t.id.equals(id))).go();

  TryItem _toItem(TryItemRow r) => TryItem(
    id: r.id,
    catalogId: r.catalogId,
    addedAt: r.addedAt,
    verdict: TryVerdict.fromName(r.verdict),
    note: r.note,
    triedAt: r.triedAt,
    boughtAt: r.boughtAt,
  );
}
