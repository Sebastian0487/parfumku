import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/catalog/catalog_loader.dart';

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('catalog_test'));
  tearDown(() => dir.deleteSync(recursive: true));

  test('copies when the file is missing', () {
    expect(catalogNeedsCopy(File('${dir.path}/c.db'), 10), isTrue);
  });

  test(
    'copies again when the bundled catalog changed size (rebuilt catalog)',
    () {
      final f = File('${dir.path}/c.db')..writeAsBytesSync(List.filled(5, 0));
      expect(catalogNeedsCopy(f, 10), isTrue);
    },
  );

  test('keeps the existing copy when sizes match', () {
    final f = File('${dir.path}/c.db')..writeAsBytesSync(List.filled(10, 0));
    expect(catalogNeedsCopy(f, 10), isFalse);
  });
}
