import '../../../core/db/app_database.dart';
import '../../../core/domain/scent.dart';

const kDefaultFavoriteGroups = {BrandGroup.lokal, BrandGroup.timurTengah};
const kDefaultIdleMonths = 6;

class SettingsRepository {
  SettingsRepository(this._db);

  final AppDatabase _db;

  static const _favoriteGroupsKey = 'favoriteGroups';
  static const _idleMonthsKey = 'idleMonths';

  Stream<String?> _watch(String key) =>
      (_db.select(_db.settings)..where((s) => s.key.equals(key)))
          .watchSingleOrNull()
          .map((row) => row?.value);

  Future<void> _set(String key, String value) => _db
      .into(_db.settings)
      .insertOnConflictUpdate(SettingsCompanion.insert(key: key, value: value));

  Stream<Set<BrandGroup>> watchFavoriteGroups() =>
      _watch(_favoriteGroupsKey).map(
        (v) => v == null
            ? kDefaultFavoriteGroups
            : {
                for (final name in v.split(','))
                  if (name.isNotEmpty) BrandGroup.fromName(name),
              },
      );

  Future<void> setFavoriteGroups(Set<BrandGroup> groups) =>
      _set(_favoriteGroupsKey, groups.map((g) => g.name).join(','));

  Stream<int> watchIdleMonths() => _watch(
    _idleMonthsKey,
  ).map((v) => int.tryParse(v ?? '') ?? kDefaultIdleMonths);

  Future<void> setIdleMonths(int months) => _set(_idleMonthsKey, '$months');
}
