import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/collection/data/collection_repository.dart';
import '../../features/collection/domain/collection_models.dart';
import '../../features/settings/data/settings_repository.dart';
import '../../features/usage/data/usage_repository.dart';
import '../../features/today/data/occasion_repository.dart';
import '../../features/try_list/data/try_repository.dart';
import '../catalog/catalog_database.dart';
import '../catalog/catalog_loader.dart';
import '../catalog/catalog_repository.dart';
import 'app_database.dart';
import 'open_app_database.dart';

/// Berkas katalog di penyimpanan aplikasi; disalin dari aset sekali per sesi.
final catalogFileProvider = FutureProvider<File>((ref) async {
  final clock = Stopwatch()..start();
  final file = await ensureCatalogFile();
  debugPrint('Berkas katalog siap: ${clock.elapsedMilliseconds} ms');
  return file;
});

final catalogDatabaseProvider = FutureProvider<CatalogDatabase>((ref) async {
  final file = await ref.watch(catalogFileProvider.future);
  final db = CatalogDatabase(
    NativeDatabase.createInBackground(
      file,
      setup: (raw) => raw.execute('PRAGMA query_only = ON'),
    ),
  );
  ref.onDispose(db.close);
  return db;
});

final catalogRepositoryProvider = FutureProvider<CatalogRepository>(
  (ref) async =>
      CatalogRepository(await ref.watch(catalogDatabaseProvider.future)),
);

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = openAppDatabase();
  ref.onDispose(db.close);
  return db;
});

final collectionRepositoryProvider = Provider<CollectionRepository>(
  (ref) => CollectionRepository(ref.watch(appDatabaseProvider)),
);

final usageRepositoryProvider = Provider<UsageRepository>(
  (ref) => UsageRepository(ref.watch(appDatabaseProvider)),
);

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepository(ref.watch(appDatabaseProvider)),
);

final bottleSnapshotsProvider = StreamProvider<List<BottleSnapshot>>(
  (ref) => ref.watch(collectionRepositoryProvider).watchBottleSnapshots(),
);

final occasionRepositoryProvider = Provider<OccasionRepository>(
  (ref) => OccasionRepository(ref.watch(appDatabaseProvider)),
);

final tryRepositoryProvider = Provider<TryRepository>(
  (ref) => TryRepository(ref.watch(appDatabaseProvider)),
);
