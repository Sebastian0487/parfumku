import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/domain/scent.dart';
import '../../usage/domain/usage_entry.dart';
import '../../usage/domain/usage_math.dart';
import '../domain/collection_models.dart';

class CollectionRepository {
  CollectionRepository(this._db);

  final AppDatabase _db;

  Future<int> addPerfume({
    required String name,
    required String brand,
    int? catalogId,
    String? gender,
    required BrandGroup brandGroup,
    required List<String> accordsOrdered,
    required Map<NoteLayer, List<String>> notes,
  }) {
    return _db.transaction(() async {
      final id = await _db
          .into(_db.perfumes)
          .insert(
            PerfumesCompanion.insert(
              name: name,
              brand: brand,
              catalogId: Value(catalogId),
              gender: Value(gender),
              brandGroup: brandGroup.name,
              createdAt: DateTime.now(),
            ),
          );
      await _db.batch((b) {
        b.insertAll(_db.perfumeAccords, [
          for (final a in rankedAccords(accordsOrdered))
            PerfumeAccordsCompanion.insert(
              perfumeId: id,
              accord: a.accord,
              weight: a.weight,
            ),
        ]);
        b.insertAll(_db.perfumeNotes, [
          for (final entry in notes.entries)
            for (final note in entry.value)
              PerfumeNotesCompanion.insert(
                perfumeId: id,
                note: note,
                layer: entry.key.name,
              ),
        ]);
      });
      return id;
    });
  }

  Future<int> addBottle({
    required int perfumeId,
    required double sizeMl,
    required double initialMl,
    double mlPerSpray = 0.1,
    required DateTime startedAt,
    int? purchasePrice,
    DateTime? purchaseDate,
    String? store,
    BottleKind kind = BottleKind.full,
  }) {
    return _db
        .into(_db.bottles)
        .insert(
          BottlesCompanion.insert(
            perfumeId: perfumeId,
            sizeMl: sizeMl,
            initialMl: initialMl,
            mlPerSpray: Value(mlPerSpray),
            startedAt: startedAt,
            purchasePrice: Value(purchasePrice),
            purchaseDate: Value(purchaseDate),
            store: Value(store),
            kind: Value(kind.name),
          ),
        );
  }

  Stream<List<BottleSnapshot>> watchBottleSnapshots() => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {
          _db.perfumes,
          _db.perfumeAccords,
          _db.perfumeNotes,
          _db.bottles,
          _db.usageLogs,
          _db.calibrations,
        },
      )
      .watch()
      .asyncMap((_) => _loadSnapshots());

  Stream<List<UsageEntry>> watchUsage(int bottleId) =>
      (_db.select(_db.usageLogs)
            ..where((l) => l.bottleId.equals(bottleId))
            ..orderBy([(l) => OrderingTerm.desc(l.usedAt)]))
          .watch()
          .map((rows) => rows.map(_toEntry).toList());

  Stream<List<UsageEntryWithBottle>> watchUsageSince(DateTime since) {
    final query = _db.select(_db.usageLogs).join([
      innerJoin(_db.bottles, _db.bottles.id.equalsExp(_db.usageLogs.bottleId)),
    ])..where(_db.usageLogs.usedAt.isBiggerOrEqualValue(since));
    return query.watch().map(
      (rows) => [
        for (final r in rows)
          UsageEntryWithBottle(
            entry: _toEntry(r.readTable(_db.usageLogs)),
            bottleId: r.readTable(_db.bottles).id,
            perfumeId: r.readTable(_db.bottles).perfumeId,
          ),
      ],
    );
  }

  Future<void> setStatus(int bottleId, BottleStatus status) =>
      (_db.update(_db.bottles)..where((b) => b.id.equals(bottleId))).write(
        BottlesCompanion(status: Value(status.name)),
      );

  Future<void> ignoreUntil(int bottleId, DateTime until) =>
      (_db.update(_db.bottles)..where((b) => b.id.equals(bottleId))).write(
        BottlesCompanion(ignoredUntil: Value(until)),
      );

  Future<void> deletePerfume(int perfumeId) =>
      (_db.delete(_db.perfumes)..where((p) => p.id.equals(perfumeId))).go();

  UsageEntry _toEntry(UsageLogRow r) =>
      UsageEntry(id: r.id, sprays: r.sprays, ml: r.ml, usedAt: r.usedAt);

  Future<List<BottleSnapshot>> _loadSnapshots() async {
    final perfumes = {
      for (final p in await _db.select(_db.perfumes).get()) p.id: p,
    };
    final accords = <int, List<AccordWeight>>{};
    for (final a in await _db.select(_db.perfumeAccords).get()) {
      accords
          .putIfAbsent(a.perfumeId, () => [])
          .add(AccordWeight(a.accord, a.weight));
    }
    final notes = <int, Map<NoteLayer, List<String>>>{};
    for (final n in await _db.select(_db.perfumeNotes).get()) {
      notes
          .putIfAbsent(n.perfumeId, () => {})
          .putIfAbsent(NoteLayer.fromName(n.layer), () => [])
          .add(n.note);
    }
    final logs = <int, List<UsageEntry>>{};
    for (final l in await _db.select(_db.usageLogs).get()) {
      logs.putIfAbsent(l.bottleId, () => []).add(_toEntry(l));
    }
    final lastCalibration = <int, CalibrationRow>{};
    for (final c in await (_db.select(
      _db.calibrations,
    )..orderBy([(c) => OrderingTerm.asc(c.at)])).get()) {
      lastCalibration[c.bottleId] = c;
    }

    final bottles = await (_db.select(
      _db.bottles,
    )..orderBy([(b) => OrderingTerm.asc(b.id)])).get();
    return [
      for (final b in bottles)
        if (perfumes[b.perfumeId] case final p?)
          _snapshot(
            b,
            p,
            accords[p.id] ?? [],
            notes[p.id] ?? {},
            logs[b.id] ?? [],
            lastCalibration[b.id],
          ),
    ];
  }

  BottleSnapshot _snapshot(
    BottleRow b,
    PerfumeRow p,
    List<AccordWeight> accords,
    Map<NoteLayer, List<String>> notes,
    List<UsageEntry> logs,
    CalibrationRow? calibration,
  ) {
    final lastUsed = logs.isEmpty
        ? null
        : logs.map((l) => l.usedAt).reduce((a, c) => a.isAfter(c) ? a : c);
    return BottleSnapshot(
      bottleId: b.id,
      perfumeId: p.id,
      perfumeName: p.name,
      brand: p.brand,
      brandGroup: BrandGroup.fromName(p.brandGroup),
      catalogId: p.catalogId,
      gender: p.gender,
      sizeMl: b.sizeMl,
      remainingMl: computeRemainingMl(
        baselineMl: calibration?.measuredMl ?? b.initialMl,
        baselineAt: calibration?.at ?? b.startedAt,
        logs: logs,
      ),
      mlPerSpray: b.mlPerSpray,
      status: BottleStatus.fromName(b.status),
      kind: BottleKind.fromName(b.kind),
      startedAt: b.startedAt,
      lastUsedAt: lastUsed,
      ignoredUntil: b.ignoredUntil,
      purchasePrice: b.purchasePrice,
      purchaseDate: b.purchaseDate,
      store: b.store,
      accords: accords..sort((a, c) => c.weight.compareTo(a.weight)),
      notes: notes,
    );
  }
}
