import '../../../core/db/app_database.dart';
import '../domain/occasion.dart';

class OccasionRepository {
  OccasionRepository(this._db);

  final AppDatabase _db;

  Stream<Map<int, Set<Occasion>>> watchAll() =>
      _db.select(_db.perfumeOccasions).watch().map((rows) {
        final result = <int, Set<Occasion>>{};
        for (final r in rows) {
          result
              .putIfAbsent(r.perfumeId, () => {})
              .add(Occasion.fromName(r.occasion));
        }
        return result;
      });

  Future<void> setOccasions(int perfumeId, Set<Occasion> occasions) {
    return _db.transaction(() async {
      await (_db.delete(
        _db.perfumeOccasions,
      )..where((o) => o.perfumeId.equals(perfumeId))).go();
      await _db.batch(
        (b) => b.insertAll(_db.perfumeOccasions, [
          for (final o in occasions)
            PerfumeOccasionsCompanion.insert(
              perfumeId: perfumeId,
              occasion: o.name,
            ),
        ]),
      );
    });
  }
}
