import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'catalog_database.dart';

bool catalogNeedsCopy(File target, int assetLength) =>
    !target.existsSync() || target.lengthSync() != assetLength;

Future<File> ensureCatalogFile() async {
  final dir = await getApplicationSupportDirectory();
  final target = File(p.join(dir.path, 'catalog_v$kCatalogVersion.db'));
  final data = await rootBundle.load('assets/catalog/catalog.db');
  if (catalogNeedsCopy(target, data.lengthInBytes)) {
    await target.writeAsBytes(
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      flush: true,
    );
  }
  for (final entity in dir.listSync()) {
    final name = p.basename(entity.path);
    if (entity is File &&
        name.startsWith('catalog_v') &&
        name.endsWith('.db') &&
        entity.path != target.path) {
      entity.deleteSync();
    }
  }
  return target;
}
