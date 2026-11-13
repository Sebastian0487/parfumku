import 'package:intl/intl.dart';

final _decimalPattern = RegExp(r'^-?\d+([.,]\d+)?$');

double? parseDecimal(String input) {
  final trimmed = input.trim();
  if (!_decimalPattern.hasMatch(trimmed)) return null;
  return double.tryParse(trimmed.replaceAll(',', '.'));
}

int? parseRupiah(String input) {
  final digits = input.replaceAll(RegExp(r'[^0-9]'), '');
  if (digits.isEmpty) return null;
  return int.tryParse(digits);
}

final _rupiah = NumberFormat.currency(
  locale: 'id_ID',
  symbol: 'Rp',
  decimalDigits: 0,
);

String formatRupiah(int amount) => _rupiah.format(amount);

String formatMl(double ml) {
  final rounded = (ml * 10).round() / 10;
  final text = rounded == rounded.truncateToDouble()
      ? rounded.toStringAsFixed(0)
      : rounded.toStringAsFixed(1).replaceAll('.', ',');
  return '$text ml';
}

String formatMlPerSpray(double ml) {
  final text = ml
      .toStringAsFixed(2)
      .replaceFirst(RegExp(r'0+$'), '')
      .replaceFirst(RegExp(r'\.$'), '')
      .replaceAll('.', ',');
  return '$text ml';
}

String formatDate(DateTime date) => DateFormat('d MMM y', 'id_ID').format(date);

String formatMonthYear(DateTime date) =>
    DateFormat('MMM y', 'id_ID').format(date);

String formatPercent(double fraction) => '${(fraction * 100).round()}%';

String? formatPriceSize(int? price, double? sizeMl) {
  if (price == null) return null;
  return sizeMl == null
      ? formatRupiah(price)
      : '${formatRupiah(price)} / ${formatMl(sizeMl)}';
}
