import 'package:drift_flutter/drift_flutter.dart';

import 'app_database.dart';

AppDatabase openAppDatabase() => AppDatabase(
  driftDatabase(
    name: 'parfum',
    native: const DriftNativeOptions(shareAcrossIsolates: true),
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  ),
);
