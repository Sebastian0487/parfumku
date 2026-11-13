class PurchaseRecord {
  const PurchaseRecord({
    required this.bottleId,
    required this.label,
    required this.price,
    required this.date,
    required this.sizeMl,
  });

  final int bottleId;
  final String label;
  final int price;
  final DateTime date;
  final double sizeMl;
}

class SaleRecord {
  const SaleRecord({
    required this.bottleId,
    required this.label,
    required this.price,
    required this.date,
    required this.remainingMlAtSale,
  });

  final int bottleId;
  final String label;
  final int price;
  final DateTime date;
  final double remainingMlAtSale;
}

class FinanceSummary {
  const FinanceSummary({required this.totalSpent, required this.totalSold});

  final int totalSpent;
  final int totalSold;

  int get net => totalSpent - totalSold;
}

FinanceSummary summarize(
  List<PurchaseRecord> purchases,
  List<SaleRecord> sales, {
  int? year,
  int? month,
}) {
  bool inRange(DateTime d) =>
      (year == null || d.year == year) && (month == null || d.month == month);
  return FinanceSummary(
    totalSpent: purchases
        .where((p) => inRange(p.date))
        .fold(0, (s, p) => s + p.price),
    totalSold: sales
        .where((s) => inRange(s.date))
        .fold(0, (s, x) => s + x.price),
  );
}

double? pricePerMl(int? price, double sizeMl) {
  if (price == null || sizeMl <= 0) return null;
  return price / sizeMl;
}
