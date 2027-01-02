import 'package:flutter/material.dart' show ThemeMode;

import '../../../core/db/app_database.dart';
import '../../../core/domain/scent.dart';
import '../../reminder/domain/reminder_planner.dart';

const kDefaultFavoriteGroups = {BrandGroup.lokal, BrandGroup.timurTengah};
const kDefaultIdleMonths = 6;
const kDefaultProfileName = 'Pengguna';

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

  static const _profileNameKey = 'profileName';
  static const _profilePhotoKey = 'profilePhotoPath';
  static const _homeSlotsKey = 'homeSlots';

  Stream<String> watchProfileName() => _watch(
    _profileNameKey,
  ).map((v) => (v == null || v.trim().isEmpty) ? kDefaultProfileName : v);

  Future<void> setProfileName(String name) =>
      _set(_profileNameKey, name.trim());

  Stream<String?> watchProfilePhotoPath() => _watch(_profilePhotoKey);

  Future<void> setProfilePhotoPath(String path) => _set(_profilePhotoKey, path);

  Stream<String?> watchHomeSlotsJson() => _watch(_homeSlotsKey);

  Future<void> setHomeSlotsJson(String json) => _set(_homeSlotsKey, json);

  static const _reminderEnabledKey = 'reminderEnabled';
  static const _reminderTimeKey = 'reminderTime';

  Stream<bool> watchReminderEnabled() =>
      _watch(_reminderEnabledKey).map((v) => v == '1');

  Future<void> setReminderEnabled(bool on) =>
      _set(_reminderEnabledKey, on ? '1' : '0');

  Stream<ReminderTime> watchReminderTime() =>
      _watch(_reminderTimeKey).map(ReminderTime.parse);

  Future<void> setReminderTime(ReminderTime time) =>
      _set(_reminderTimeKey, time.toStorage());

  static const _themeModeKey = 'themeMode';

  Stream<ThemeMode> watchThemeMode() => _watch(
    _themeModeKey,
  ).map((v) => ThemeMode.values.asNameMap()[v] ?? ThemeMode.system);

  Future<void> setThemeMode(ThemeMode mode) => _set(_themeModeKey, mode.name);
}
