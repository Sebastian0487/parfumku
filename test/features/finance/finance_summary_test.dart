import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/finance/domain/finance_summary.dart';

PurchaseRecord _buy(int price, DateTime date) => PurchaseRecord(
  bottleId: 1,
  label: 'A',
  price: price,
  date: date,
  sizeMl: 100,
);

SaleRecord _sell(int price, DateTime date) => SaleRecord(
  bottleId: 1,
  label: 'A',
  price: price,
  date: date,
  remainingMlAtSale: 90,
);

void main() {
  final purchases = [
    _buy(500000, DateTime(2026, 10, 5)),
    _buy(750000, DateTime(2026, 11, 2)),
  ];
  final sales = [_sell(300000, DateTime(2026, 11, 10))];

  test('summarize totals all time', () {
    final s = summarize(purchases, sales);
    expect(s.totalSpent, 1250000);
    expect(s.totalSold, 300000);
    expect(s.net, 950000);
  });

  test('summarize filters by month', () {
    final s = summarize(purchases, sales, year: 2026, month: 10);
    expect(s.totalSpent, 500000);
    expect(s.totalSold, 0);
    expect(s.net, 500000);
  });

  test('summarize filters by year', () {
    final s = summarize(purchases, sales, year: 2025);
    expect(s.totalSpent, 0);
  });

  test('pricePerMl', () {
    expect(pricePerMl(1000000, 100), 10000);
    expect(pricePerMl(null, 100), isNull);
    expect(pricePerMl(1000, 0), isNull);
  });
}
