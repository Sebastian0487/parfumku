import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../collection/data/collection_repository.dart';
import '../../collection/domain/collection_models.dart';
import '../domain/finance_summary.dart';

class FinanceRepository {
  FinanceRepository(this._db, this._collection);

  final AppDatabase _db;
  final CollectionRepository _collection;

  Future<void> sellBottle(
    int bottleId, {
    required int price,
    required DateTime soldAt,
    String? note,
  }) async {
    final existing = await (_db.select(
      _db.sales,
    )..where((s) => s.bottleId.equals(bottleId))).getSingleOrNull();
    if (existing != null) throw StateError('Botol ini sudah terjual');
    final bottle = (await _collection.watchBottleSnapshots().first).firstWhere(
      (b) => b.bottleId == bottleId,
    );
    await _db.transaction(() async {
      await _db
          .into(_db.sales)
          .insert(
            SalesCompanion.insert(
              bottleId: bottleId,
              price: price,
              soldAt: soldAt,
              remainingMlAtSale: bottle.remainingMl,
              note: Value(note),
            ),
          );
      await _collection.setStatus(bottleId, BottleStatus.sold);
    });
  }

  /// Pembelian botol penuh; dekan dan sampel dipisah di [watchSmallPurchases].
  Stream<List<PurchaseRecord>> watchPurchases() => _watchPurchases(full: true);

  Stream<List<PurchaseRecord>> watchSmallPurchases() =>
      _watchPurchases(full: false);

  Stream<List<PurchaseRecord>> _watchPurchases({required bool full}) {
    final isFull = _db.bottles.kind.equals(BottleKind.full.name);
    final query = _db.select(_db.bottles).join([
      innerJoin(_db.perfumes, _db.perfumes.id.equalsExp(_db.bottles.perfumeId)),
    ])..where(
      _db.bottles.purchasePrice.isNotNull() & (full ? isFull : isFull.not()),
    );
    return query.watch().map(
      (rows) => [
        for (final r in rows)
          _purchase(r.readTable(_db.bottles), r.readTable(_db.perfumes)),
      ],
    );
  }

  Stream<List<SaleRecord>> watchSales() {
    final query = _db.select(_db.sales).join([
      innerJoin(_db.bottles, _db.bottles.id.equalsExp(_db.sales.bottleId)),
      innerJoin(_db.perfumes, _db.perfumes.id.equalsExp(_db.bottles.perfumeId)),
    ]);
    return query.watch().map(
      (rows) => [
        for (final r in rows)
          SaleRecord(
            bottleId: r.readTable(_db.sales).bottleId,
            label: _label(r.readTable(_db.perfumes)),
            price: r.readTable(_db.sales).price,
            date: r.readTable(_db.sales).soldAt,
            remainingMlAtSale: r.readTable(_db.sales).remainingMlAtSale,
          ),
      ],
    );
  }

  PurchaseRecord _purchase(BottleRow b, PerfumeRow p) => PurchaseRecord(
    bottleId: b.id,
    label: _label(p),
    price: b.purchasePrice!,
    date: b.purchaseDate ?? b.startedAt,
    sizeMl: b.sizeMl,
  );

  String _label(PerfumeRow p) => '${p.brand} ${p.name}';
}
