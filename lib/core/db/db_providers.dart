import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../catalog/catalog_database.dart';
import '../catalog/catalog_loader.dart';
import '../catalog/catalog_repository.dart';

final catalogDatabaseProvider = FutureProvider<CatalogDatabase>((ref) async {
  final file = await ensureCatalogFile();
  final db = CatalogDatabase(NativeDatabase.createInBackground(
    file,
    setup: (raw) => raw.execute('PRAGMA query_only = ON'),
  ));
  ref.onDispose(db.close);
  return db;
});

final catalogRepositoryProvider = FutureProvider<CatalogRepository>(
  (ref) async => CatalogRepository(await ref.watch(catalogDatabaseProvider.future)),
);
