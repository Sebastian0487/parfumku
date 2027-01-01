import 'package:drift/wasm.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlite3/wasm.dart';
import 'package:typed_data/typed_buffers.dart';

import '../../features/recommendation/domain/ranking.dart';
import '../../features/recommendation/domain/recommender.dart';
import '../db/db_providers.dart';
import 'catalog_database.dart';

const _catalogPath = '/catalog.db';

/// Katalog dibaca dari aset ke sqlite3 wasm di memori (browser tidak punya
/// berkas lokal); hanya baca.
Future<CatalogDatabase> openCatalogDatabase(Ref ref) async {
  final sqlite3 = await WasmSqlite3.loadFromUrl(Uri.parse('sqlite3.wasm'));
  final fileSystem = InMemoryFileSystem();
  sqlite3.registerVirtualFileSystem(fileSystem, makeDefault: true);
  final asset = await rootBundle.load('assets/catalog/catalog.db');
  final bytes = asset.buffer.asUint8List(asset.offsetInBytes, asset.lengthInBytes);
  fileSystem.fileData[_catalogPath] = Uint8Buffer(bytes.length)
    ..setRange(0, bytes.length, bytes);
  return CatalogDatabase(
    WasmDatabase.opened(
      sqlite3.open(_catalogPath),
      setup: (raw) => raw.execute('PRAGMA query_only = ON'),
    ),
  );
}

/// Tanpa isolate di web: dihitung di thread utama lewat repositori katalog.
Future<List<Recommendation>> rankCatalog(Ref ref, RankingJob job) async {
  final catalog = await ref.read(catalogRepositoryProvider.future);
  return rankIdeas(
    job,
    ({required withNotes}) =>
        catalog.loadRecommendationCandidates(withNotes: withNotes),
    log: debugPrint,
  );
}
