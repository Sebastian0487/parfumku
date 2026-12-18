import 'package:drift/drift.dart';

part 'catalog_database.g.dart';

const kCatalogVersion = 5;

@DataClassName('CatalogPerfumeRow')
@TableIndex(name: 'idx_catalog_search', columns: {#searchKey})
class CatalogPerfumes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get brand => text()();
  TextColumn get country => text().nullable()();
  TextColumn get gender => text().nullable()();
  IntColumn get year => integer().nullable()();
  RealColumn get ratingValue => real().nullable()();
  IntColumn get ratingCount => integer().withDefault(const Constant(0))();
  IntColumn get priceIdr => integer().nullable()();
  RealColumn get sizeMl => real().nullable()();
  RealColumn get longevity => real().nullable()();
  RealColumn get sillage => real().nullable()();
  RealColumn get seasonWinter => real().nullable()();
  RealColumn get seasonSpring => real().nullable()();
  RealColumn get seasonSummer => real().nullable()();
  RealColumn get seasonAutumn => real().nullable()();
  TextColumn get brandGroup => text()();
  BoolColumn get isCurated => boolean().withDefault(const Constant(false))();
  BoolColumn get isPopular => boolean().withDefault(const Constant(false))();
  BoolColumn get accordsInferred =>
      boolean().withDefault(const Constant(false))();
  RealColumn get popularityScore => real().withDefault(const Constant(0))();
  TextColumn get searchKey => text()();
}

@TableIndex(name: 'idx_catalog_accords_perfume', columns: {#perfumeId})
class CatalogAccords extends Table {
  IntColumn get perfumeId => integer().references(CatalogPerfumes, #id)();
  TextColumn get accord => text()();
  RealColumn get weight => real()();
}

@TableIndex(name: 'idx_catalog_notes_perfume', columns: {#perfumeId})
class CatalogNotes extends Table {
  IntColumn get perfumeId => integer().references(CatalogPerfumes, #id)();
  TextColumn get note => text()();
  TextColumn get layer => text()();
}

class CatalogMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(
  tables: [CatalogPerfumes, CatalogAccords, CatalogNotes, CatalogMeta],
)
class CatalogDatabase extends _$CatalogDatabase {
  CatalogDatabase(super.e);

  @override
  int get schemaVersion => 1;
}
