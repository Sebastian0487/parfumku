import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/catalog/search_key.dart';

void main() {
  final entries =
      (jsonDecode(File('tool/data/curated.json').readAsStringSync()) as List)
          .cast<Map<String, dynamic>>();

  test('curated list is not empty', () {
    expect(entries, isNotEmpty);
  });

  test('every curated entry is complete and sourced', () {
    for (final e in entries) {
      final label = '${e['brand']} ${e['name']}';
      expect((e['name'] as String?)?.trim(), isNotEmpty, reason: label);
      expect((e['brand'] as String?)?.trim(), isNotEmpty, reason: label);
      expect(e['group'], isIn(['lokal', 'timurTengah']), reason: label);
      expect(e['gender'], isIn(['male', 'female', 'unisex']), reason: label);
      final accords = (e['accords'] as List).cast<String>();
      expect(accords.length, inInclusiveRange(1, 5), reason: label);
      expect(e['notes'], isA<Map<String, dynamic>>(), reason: label);
      expect(e['popular'], isA<bool>(), reason: label);
      expect(e['source'] as String, startsWith('https://'), reason: label);
    }
  });

  test('curated entries are unique by name+brand', () {
    final keys = entries
        .map((e) => foldForSearch('${e['name']} ${e['brand']}'))
        .toList();
    expect(keys.toSet().length, keys.length);
  });
}
