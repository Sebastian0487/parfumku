import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/db/app_database.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/finance/data/finance_repository.dart';
import 'package:parfum_application_1/features/usage/data/usage_repository.dart';

void main() {
  late AppDatabase db;
  late CollectionRepository collection;
  late FinanceRepository finance;
  late int pricedBottle;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    collection = CollectionRepository(db);
    finance = FinanceRepository(db, collection);
    final perfumeId = await collection.addPerfume(
      name: 'Sauvage',
      brand: 'Dior',
      brandGroup: BrandGroup.designer,
      accordsOrdered: ['citrus'],
      notes: const {},
    );
    pricedBottle = await collection.addBottle(
      perfumeId: perfumeId,
      sizeMl: 100,
      initialMl: 100,
      startedAt: DateTime(2025, 11, 1),
      purchasePrice: 1500000,
      purchaseDate: DateTime(2025, 11, 1),
    );
    await collection.addBottle(
      perfumeId: perfumeId,
      sizeMl: 10,
      initialMl: 10,
      startedAt: DateTime(2026, 1, 1),
    );
    await UsageRepository(
      db,
    ).logSprays(pricedBottle, 100, at: DateTime(2026, 1, 1));
  });

  tearDown(() => db.close());

  test(
    'sellBottle records the sale with remaining ml and marks it sold',
    () async {
      await finance.sellBottle(
        pricedBottle,
        price: 900000,
        soldAt: DateTime(2026, 11, 10),
      );

      final sales = await finance.watchSales().first;
      expect(sales.single.price, 900000);
      expect(sales.single.remainingMlAtSale, closeTo(90, 1e-9));
      expect(sales.single.label, 'Dior Sauvage');

      final bottle = (await collection.watchBottleSnapshots().first).firstWhere(
        (b) => b.bottleId == pricedBottle,
      );
      expect(bottle.status, BottleStatus.sold);
    },
  );

  test('selling the same bottle twice throws', () async {
    await finance.sellBottle(
      pricedBottle,
      price: 1,
      soldAt: DateTime(2026, 11, 10),
    );
    expect(
      () => finance.sellBottle(
        pricedBottle,
        price: 1,
        soldAt: DateTime(2026, 11, 11),
      ),
      throwsStateError,
    );
  });

  test(
    'purchases include sold bottles and skip bottles without a price',
    () async {
      await finance.sellBottle(
        pricedBottle,
        price: 1,
        soldAt: DateTime(2026, 11, 10),
      );
      final purchases = await finance.watchPurchases().first;
      expect(purchases, hasLength(1));
      expect(purchases.single.price, 1500000);
      expect(purchases.single.date, DateTime(2025, 11, 1));
    },
  );
}
