import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/catalog/search_key.dart';

void main() {
  test('foldForSearch lowercases and turns punctuation into single spaces', () {
    expect(foldForSearch("Eau d'Issey Pour Homme"), 'eau d issey pour homme');
    expect(foldForSearch('  Club   de-Nuit  '), 'club de nuit');
  });

  test('foldForSearch removes diacritics', () {
    expect(foldForSearch('Côte-d’Azur'), 'cote d azur');
    expect(foldForSearch('Ünïcödé Àçcènt'), 'unicode accent');
  });
}
