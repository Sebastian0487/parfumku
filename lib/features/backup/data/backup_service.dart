import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';

const kBackupAppId = 'parfum';
const kTableSinceVersion = {'perfume_occasions': 2, 'try_items': 3};

/// Cadangan sebelum versi ini membawa nomor katalog urut yang sudah tidak berlaku.
const kStableCatalogIdSince = 4;

/// Cadangan sebelum versi ini belum punya kolom `kind` pada botol.
const kBottleKindSince = 5;

class BackupFormatException implements Exception {
  const BackupFormatException(this.message);

  final String message;

  @override
  String toString() => message;
}

typedef _TableSpec = (
  String name,
  TableInfo table,
  Insertable Function(Map<String, dynamic> json),
);

class BackupService {
  BackupService(this._db);

  final AppDatabase _db;

  List<_TableSpec> get _tables => [
    ('perfumes', _db.perfumes, PerfumeRow.fromJson),
    ('perfume_occasions', _db.perfumeOccasions, PerfumeOccasionRow.fromJson),
    ('perfume_accords', _db.perfumeAccords, PerfumeAccordRow.fromJson),
    ('perfume_notes', _db.perfumeNotes, PerfumeNoteRow.fromJson),
    ('bottles', _db.bottles, BottleRow.fromJson),
    ('usage_logs', _db.usageLogs, UsageLogRow.fromJson),
    ('calibrations', _db.calibrations, CalibrationRow.fromJson),
    ('sales', _db.sales, SaleRow.fromJson),
    ('settings', _db.settings, SettingRow.fromJson),
    ('try_items', _db.tryItems, TryItemRow.fromJson),
  ];

  Future<String> exportJson() async {
    final tables = <String, dynamic>{};
    for (final (name, table, _) in _tables) {
      final rows = await _db.select(table).get();
      tables[name] = [for (final row in rows) (row as DataClass).toJson()];
    }
    return jsonEncode({
      'app': kBackupAppId,
      'schemaVersion': _db.schemaVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'tables': tables,
    });
  }

  Future<void> importJson(String json) async {
    final parsed = _parse(json);
    await _db.transaction(() async {
      for (final (_, table, _) in _tables.reversed) {
        await _db.delete(table).go();
      }
      for (final (name, table, _) in _tables) {
        await _db.batch((b) => b.insertAll(table, parsed.tables[name]!));
      }
      if (parsed.version < kStableCatalogIdSince) {
        await _db.migrateToStableCatalogIds();
      }
    });
  }

  Map<String, dynamic> _upgradeRow(
    String table,
    int version,
    Map<String, dynamic> row,
  ) {
    if (table == 'bottles' && version < kBottleKindSince) {
      return {...row, 'kind': 'full'};
    }
    return row;
  }

  ({int version, Map<String, List<Insertable>> tables}) _parse(String json) {
    final Object? decoded;
    try {
      decoded = jsonDecode(json);
    } on FormatException {
      throw const BackupFormatException('File bukan cadangan yang valid.');
    }
    if (decoded is! Map<String, dynamic> || decoded['app'] != kBackupAppId) {
      throw const BackupFormatException('File ini bukan cadangan Parfumku.');
    }
    final version = decoded['schemaVersion'];
    if (version is! int || version > _db.schemaVersion) {
      throw const BackupFormatException(
        'Cadangan dibuat oleh versi aplikasi yang lebih baru. Perbarui aplikasi dulu.',
      );
    }
    final tables = decoded['tables'];
    if (tables is! Map<String, dynamic>) {
      throw const BackupFormatException('Isi cadangan tidak lengkap.');
    }
    final result = <String, List<Insertable>>{};
    for (final (name, _, fromJson) in _tables) {
      final rows = tables[name];
      if (rows == null && version < (kTableSinceVersion[name] ?? 1)) {
        result[name] = const [];
        continue;
      }
      if (rows is! List) {
        throw BackupFormatException('Tabel $name tidak ada di cadangan.');
      }
      try {
        result[name] = [
          for (final row in rows)
            fromJson(_upgradeRow(name, version, row as Map<String, dynamic>)),
        ];
      } catch (_) {
        throw BackupFormatException('Data $name di cadangan rusak.');
      }
    }
    return (version: version, tables: result);
  }
}
