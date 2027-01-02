import 'package:drift/drift.dart';

import '../catalog/search_key.dart';
import '../catalog/stable_catalog_id.dart';

part 'app_database.g.dart';

@DataClassName('PerfumeRow')
class Perfumes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get brand => text()();
  IntColumn get catalogId => integer().nullable()();
  TextColumn get gender => text().nullable()();
  TextColumn get brandGroup => text()();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('PerfumeAccordRow')
class PerfumeAccords extends Table {
  IntColumn get perfumeId =>
      integer().references(Perfumes, #id, onDelete: KeyAction.cascade)();
  TextColumn get accord => text()();
  RealColumn get weight => real()();
}

@DataClassName('PerfumeNoteRow')
class PerfumeNotes extends Table {
  IntColumn get perfumeId =>
      integer().references(Perfumes, #id, onDelete: KeyAction.cascade)();
  TextColumn get note => text()();
  TextColumn get layer => text()();
}

@DataClassName('BottleRow')
class Bottles extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get perfumeId =>
      integer().references(Perfumes, #id, onDelete: KeyAction.cascade)();
  RealColumn get sizeMl => real()();
  RealColumn get initialMl => real()();
  RealColumn get mlPerSpray => real().withDefault(const Constant(0.1))();
  DateTimeColumn get startedAt => dateTime()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  IntColumn get purchasePrice => integer().nullable()();
  DateTimeColumn get purchaseDate => dateTime().nullable()();
  TextColumn get store => text().nullable()();
  DateTimeColumn get ignoredUntil => dateTime().nullable()();
  TextColumn get kind => text().withDefault(const Constant('full'))();
}

@DataClassName('UsageLogRow')
class UsageLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get bottleId =>
      integer().references(Bottles, #id, onDelete: KeyAction.cascade)();
  IntColumn get sprays => integer()();
  RealColumn get ml => real()();
  DateTimeColumn get usedAt => dateTime()();
}

@DataClassName('CalibrationRow')
class Calibrations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get bottleId =>
      integer().references(Bottles, #id, onDelete: KeyAction.cascade)();
  RealColumn get measuredMl => real()();
  RealColumn get mlPerSprayAfter => real()();
  DateTimeColumn get at => dateTime()();
}

@DataClassName('SaleRow')
class Sales extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get bottleId => integer().unique().references(
    Bottles,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get price => integer()();
  DateTimeColumn get soldAt => dateTime()();
  RealColumn get remainingMlAtSale => real()();
  TextColumn get note => text().nullable()();
}

@DataClassName('SettingRow')
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DataClassName('PerfumeOccasionRow')
class PerfumeOccasions extends Table {
  IntColumn get perfumeId =>
      integer().references(Perfumes, #id, onDelete: KeyAction.cascade)();
  TextColumn get occasion => text()();

  @override
  Set<Column> get primaryKey => {perfumeId, occasion};
}

@DataClassName('TryItemRow')
class TryItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get catalogId => integer().unique()();
  DateTimeColumn get addedAt => dateTime()();
  TextColumn get verdict => text().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get triedAt => dateTime().nullable()();
  DateTimeColumn get boughtAt => dateTime().nullable()();
}

@DriftDatabase(
  tables: [
    Perfumes,
    PerfumeOccasions,
    TryItems,
    PerfumeAccords,
    PerfumeNotes,
    Bottles,
    UsageLogs,
    Calibrations,
    Sales,
    Settings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) await m.createTable(perfumeOccasions);
      if (from < 3) await m.createTable(tryItems);
      if (from < 4) await migrateToStableCatalogIds();
      if (from < 5) await m.addColumn(bottles, bottles.kind);
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// Nomor katalog lama berupa urutan yang bergeser tiap katalog dibangun
  /// ulang. Parfum koleksi dihitung ulang dari nama dan merek; daftar Coba
  /// tidak menyimpan keduanya sehingga dikosongkan.
  Future<void> migrateToStableCatalogIds() async {
    for (final p in await select(perfumes).get()) {
      if (p.catalogId == null) continue;
      await (update(perfumes)..where((t) => t.id.equals(p.id))).write(
        PerfumesCompanion(
          catalogId: Value(
            stableCatalogId(foldForSearch('${p.name} ${p.brand}')),
          ),
        ),
      );
    }
    await delete(tryItems).go();
  }
}
