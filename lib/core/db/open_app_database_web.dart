import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
import 'package:sqlite3/wasm.dart';

import 'app_database.dart';

/// Dibuka di thread utama dengan IndexedDB, tanpa web worker (jalur cadangan
/// drift saat worker tidak tersedia); dipilih karena "Load failed" di iPhone mode
/// layar utama, yang diduga berasal dari worker.
AppDatabase openAppDatabase() => AppDatabase(
  LazyDatabase(() async {
    final sqlite3 = await WasmSqlite3.loadFromUrl(Uri.parse('sqlite3.wasm'));
    final fileSystem = await IndexedDbFileSystem.open(dbName: 'parfum');
    sqlite3.registerVirtualFileSystem(fileSystem, makeDefault: true);
    return WasmDatabase(
      sqlite3: sqlite3,
      path: '/parfum.db',
      fileSystem: fileSystem,
    );
  }),
);
