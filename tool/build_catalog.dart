import 'dart:io';

import 'package:drift/native.dart';
import 'package:parfum_application_1/core/catalog/catalog_database.dart';
import 'package:parfum_application_1/core/domain/scent.dart';

import 'catalog/catalog_builder.dart';
import 'catalog/note_accord_model.dart';

const _outputPath = 'assets/catalog/catalog.db';

/// Dataset penuh disaring agar ukuran aset terkendali: cukup suara, rilis
/// baru, atau merek lokal (lihat PRD 2026-12-18-katalog-fragrantica-2026).
const _minVotes = 10;
const _recentYear = 2025;

bool _keepFromFull(BuiltPerfume p) =>
    p.ratingCount >= _minVotes ||
    (p.year ?? 0) >= _recentYear ||
    p.brandGroup == BrandGroup.lokal;

Future<void> main(List<String> args) async {
  if (args.isEmpty) {
    stderr.writeln(
      'usage: dart run tool/build_catalog.dart <fragrantica.csv> [local.csv ...]',
    );
    exit(2);
  }
  final overrides = parseBrandGroupOverrides(
    File('tool/data/brand_groups.json').readAsStringSync(),
  );
  final curated = parseCurated(
    File('tool/data/curated.json').readAsStringSync(),
  );

  final fragrantica = <RawCatalogRow>[];
  final fragranticaFull = <RawCatalogRow>[];
  final local = <RawCatalogRow>[];
  for (final path in args) {
    final rows = readCsvRows(decodeCsvBytes(File(path).readAsBytesSync()));
    switch (detectFormat(rows.isEmpty ? const [] : rows.first.keys)) {
      case CatalogSource.fragrantica:
        fragrantica.addAll(
          rows.map(parseFragranticaRow).whereType<RawCatalogRow>(),
        );
      case CatalogSource.fragranticaFull:
        fragranticaFull.addAll(
          rows.map(parseFragranticaFullRow).whereType<RawCatalogRow>(),
        );
      case CatalogSource.local:
        local.addAll(rows.map(parseLocalRow).whereType<RawCatalogRow>());
      case null:
        stderr.writeln('unknown CSV format: $path');
        exit(1);
    }
    stdout.writeln('$path: ${rows.length} rows');
  }

  final model = NoteAccordModel.train([...fragrantica, ...fragranticaFull]);
  var localWithoutAccords = 0;
  final localBuilt = [
    for (final row in local)
      buildFromRow(
        row,
        overrides,
        accords: model.inferAccords(row.allNotes),
        listedInStore: true,
        accordsInferred: true,
      ),
  ];
  localWithoutAccords = localBuilt.where((p) => p.accords.isEmpty).length;

  final items = mergeCurated(
    dedupeByKey([
      for (final row in fragrantica) buildFromRow(row, overrides),
      ...fragranticaFull
          .map((row) => buildFromRow(row, overrides))
          .where(_keepFromFull),
      ...localBuilt,
    ]),
    curated,
  );
  assignPopularity(items);

  final out = File(_outputPath);
  out.parent.createSync(recursive: true);
  if (out.existsSync()) out.deleteSync();
  final db = CatalogDatabase(NativeDatabase(out));
  await writeCatalog(
    db,
    withoutUnusedNotes(fillGapsFromLocal(items, localBuilt)),
  );
  await db.customStatement('VACUUM');
  await db.close();

  stdout.writeln(
    'fragrantica: ${fragrantica.length}, full: ${fragranticaFull.length}, local: ${local.length} '
    '(no inferred accords: $localWithoutAccords), curated: ${curated.length}',
  );
  for (final group in items.map((p) => p.brandGroup).toSet()) {
    final members = items.where((p) => p.brandGroup == group);
    stdout.writeln(
      '${group.name}: ${members.length} '
      '(recommendable ${members.where((p) => p.isPopular && p.accords.isNotEmpty).length})',
    );
  }
  stdout.writeln(
    'wrote $_outputPath (${(out.lengthSync() / 1024 / 1024).toStringAsFixed(1)} MB)',
  );
}
