import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/core/format/formatters.dart';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  group('parseDecimal', () {
    test('accepts comma and dot decimals, trims spaces', () {
      expect(parseDecimal('0,1'), 0.1);
      expect(parseDecimal(' 60.5 '), 60.5);
      expect(parseDecimal('100'), 100);
    });

    test('rejects empty and invalid input', () {
      expect(parseDecimal(''), isNull);
      expect(parseDecimal('abc'), isNull);
      expect(parseDecimal('1,2,3'), isNull);
    });
  });

  test('formatMl uses one decimal with comma and drops ,0', () {
    expect(formatMl(99.6), '99,6 ml');
    expect(formatMl(100), '100 ml');
    expect(formatMl(0.04), '0 ml');
  });

  test('formatMlPerSpray shows up to two decimals', () {
    expect(formatMlPerSpray(0.1), '0,1 ml');
    expect(formatMlPerSpray(0.083), '0,08 ml');
    expect(formatMlPerSpray(0.2), '0,2 ml');
  });

  test('formatPriceSize shows store price with bottle size', () {
    expect(formatPriceSize(249000, 50), 'Rp249.000 / 50 ml');
    expect(formatPriceSize(249000, null), 'Rp249.000');
    expect(formatPriceSize(null, 50), isNull);
  });

  test('formatRupiah formats without decimals', () {
    expect(formatRupiah(1250000), 'Rp1.250.000');
  });

  test('formatDate uses Indonesian short month', () {
    expect(formatDate(DateTime(2026, 11, 13)), '13 Nov 2026');
  });
}
