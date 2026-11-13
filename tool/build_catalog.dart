import 'dart:io';

import 'package:drift/native.dart';
import 'package:parfum_application_1/core/catalog/catalog_database.dart';

import 'catalog/catalog_builder.dart';

const _outputPath = 'assets/catalog/catalog.db';

Future<void> main(List<String> args) async {
  if (args.isEmpty) {
    stderr.writeln('usage: dart run tool/build_catalog.dart <kaggle.csv>');
    exit(2);
  }
  final csvRows = readCsvRows(
    decodeCsvBytes(File(args.first).readAsBytesSync()),
  );
  final overrides = parseBrandGroupOverrides(
    File('tool/data/brand_groups.json').readAsStringSync(),
  );
  final curated = parseCurated(
    File('tool/data/curated.json').readAsStringSync(),
  );

  final parsed = csvRows.map(parseCsvRow).whereType<RawCatalogRow>().toList();
  final items = mergeCurated([
    for (final row in parsed) buildFromRow(row, overrides),
  ], curated);
  assignPopularity(items);

  final out = File(_outputPath);
  out.parent.createSync(recursive: true);
  if (out.existsSync()) out.deleteSync();
  final db = CatalogDatabase(NativeDatabase(out));
  await writeCatalog(db, items);
  await db.customStatement('VACUUM');
  await db.close();

  stdout.writeln(
    'CSV rows: ${csvRows.length}, parsed: ${parsed.length}, '
    'skipped: ${csvRows.length - parsed.length}, curated: ${curated.length}',
  );
  for (final group in items.map((p) => p.brandGroup).toSet()) {
    final members = items.where((p) => p.brandGroup == group);
    stdout.writeln(
      '${group.name}: ${members.length} '
      '(popular ${members.where((p) => p.isPopular).length})',
    );
  }
  stdout.writeln(
    'wrote $_outputPath (${(out.lengthSync() / 1024 / 1024).toStringAsFixed(1)} MB)',
  );
}
