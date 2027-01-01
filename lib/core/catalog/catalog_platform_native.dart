import 'dart:io';
import 'dart:isolate';

import 'package:drift/native.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/recommendation/domain/ranking.dart';
import '../../features/recommendation/domain/recommender.dart';
import 'catalog_database.dart';
import 'catalog_loader.dart';
import 'catalog_raw_loader.dart';

/// Berkas katalog di penyimpanan aplikasi; disalin dari aset sekali per sesi.
final catalogFileProvider = FutureProvider<File>((ref) async {
  final clock = Stopwatch()..start();
  final file = await ensureCatalogFile();
  debugPrint('Berkas katalog siap: ${clock.elapsedMilliseconds} ms');
  return file;
});

Future<CatalogDatabase> openCatalogDatabase(Ref ref) async {
  final file = await ref.watch(catalogFileProvider.future);
  return CatalogDatabase(
    NativeDatabase.createInBackground(
      file,
      setup: (raw) => raw.execute('PRAGMA query_only = ON'),
    ),
  );
}

Future<List<Recommendation>> _rankFromFile(RankingJob job, String path) =>
    rankIdeas(
      job,
      ({required withNotes}) async =>
          loadRecommendationCandidatesFromFile(path, withNotes: withNotes),
      log: debugPrint,
    );

/// Menjalankan perhitungan di isolate yang membaca katalog sendiri (langsung
/// dengan sqlite3), sehingga puluhan ribu parfum tidak disalin antar-isolate;
/// hanya hasilnya yang kembali.
Future<List<Recommendation>> rankInIsolate(RankingJob job, String path) =>
    Isolate.run(() => _rankFromFile(job, path));

Future<List<Recommendation>> rankCatalog(Ref ref, RankingJob job) async {
  final file = await ref.read(catalogFileProvider.future);
  return rankInIsolate(job, file.path);
}
