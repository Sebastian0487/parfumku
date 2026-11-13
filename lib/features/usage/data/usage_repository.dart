import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../domain/usage_entry.dart';
import '../domain/usage_math.dart';

class UsageRepository {
  UsageRepository(this._db);

  final AppDatabase _db;

  Future<void> logSprays(int bottleId, int sprays, {DateTime? at}) async {
    final bottle = await _bottle(bottleId);
    await _db
        .into(_db.usageLogs)
        .insert(
          UsageLogsCompanion.insert(
            bottleId: bottleId,
            sprays: sprays,
            ml: spraysToMl(sprays, bottle.mlPerSpray),
            usedAt: at ?? DateTime.now(),
          ),
        );
  }

  Future<void> deleteLog(int logId) =>
      (_db.delete(_db.usageLogs)..where((l) => l.id.equals(logId))).go();

  Future<void> calibrate(int bottleId, double measuredMl) {
    return _db.transaction(() async {
      final bottle = await _bottle(bottleId);
      final last =
          await (_db.select(_db.calibrations)
                ..where((c) => c.bottleId.equals(bottleId))
                ..orderBy([(c) => OrderingTerm.desc(c.at)])
                ..limit(1))
              .getSingleOrNull();
      final baselineMl = last?.measuredMl ?? bottle.initialMl;
      final baselineAt = last?.at ?? bottle.startedAt;
      final logs =
          (await (_db.select(
                _db.usageLogs,
              )..where((l) => l.bottleId.equals(bottleId))).get())
              .map(
                (l) => UsageEntry(
                  id: l.id,
                  sprays: l.sprays,
                  ml: l.ml,
                  usedAt: l.usedAt,
                ),
              )
              .toList();

      final newPerSpray =
          recalibratedMlPerSpray(
            baselineMl: baselineMl,
            measuredMl: measuredMl,
            spraysSinceBaseline: spraysSince(baselineAt, logs),
          ) ??
          bottle.mlPerSpray;

      await _db
          .into(_db.calibrations)
          .insert(
            CalibrationsCompanion.insert(
              bottleId: bottleId,
              measuredMl: measuredMl,
              mlPerSprayAfter: newPerSpray,
              at: DateTime.now(),
            ),
          );
      await (_db.update(_db.bottles)..where((b) => b.id.equals(bottleId)))
          .write(BottlesCompanion(mlPerSpray: Value(newPerSpray)));
    });
  }

  Future<BottleRow> _bottle(int id) =>
      (_db.select(_db.bottles)..where((b) => b.id.equals(id))).getSingle();
}
