import '../../../core/domain/scent.dart';
import '../../collection/domain/collection_models.dart';
import '../../today/domain/day_part.dart';
import '../../today/domain/occasion.dart';
import '../../today/domain/today_picker.dart';

const kReminderPickDays = 7;
const kReminderGenericDays = 7;
const kReminderDefaultHour = 7;
const kReminderPayloadPrefix = 'reminder:';
const kReminderGenericTitle = 'Parfumku';
const kReminderGenericBody = 'Sudah pilih parfum hari ini?';

class ReminderTime {
  const ReminderTime(this.hour, this.minute);

  static const defaultTime = ReminderTime(kReminderDefaultHour, 0);

  final int hour;
  final int minute;

  /// "HH:mm"; nilai rusak kembali ke jam bawaan.
  static ReminderTime parse(String? raw) {
    final parts = raw?.split(':');
    if (parts == null || parts.length != 2) return defaultTime;
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) {
      return defaultTime;
    }
    return ReminderTime(h, m);
  }

  String toStorage() =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  @override
  bool operator ==(Object other) =>
      other is ReminderTime && other.hour == hour && other.minute == minute;

  @override
  int get hashCode => Object.hash(hour, minute);
}

class PlannedReminder {
  const PlannedReminder({
    required this.id,
    required this.at,
    required this.title,
    required this.body,
    this.bottleId,
  });

  final int id;
  final DateTime at;
  final String title;
  final String body;
  final int? bottleId;

  String get payload => bottleId == null
      ? '${kReminderPayloadPrefix}generic'
      : '${kReminderPayloadPrefix}bottle=$bottleId';
}

/// Nomor hari sejak 2020-01-01; unik per tanggal kalender.
int reminderIdFor(DateTime day) => DateTime.utc(
  day.year,
  day.month,
  day.day,
).difference(DateTime.utc(2020)).inDays;

int? reminderBottleId(String? payload) {
  const key = '${kReminderPayloadPrefix}bottle=';
  if (payload == null || !payload.startsWith(key)) return null;
  return int.tryParse(payload.substring(key.length));
}

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

BottleSnapshot _usedAt(BottleSnapshot b, DateTime at) => BottleSnapshot(
  bottleId: b.bottleId,
  perfumeId: b.perfumeId,
  perfumeName: b.perfumeName,
  brand: b.brand,
  brandGroup: b.brandGroup,
  catalogId: b.catalogId,
  gender: b.gender,
  sizeMl: b.sizeMl,
  remainingMl: b.remainingMl,
  mlPerSpray: b.mlPerSpray,
  status: b.status,
  startedAt: b.startedAt,
  lastUsedAt: at,
  ignoredUntil: b.ignoredUntil,
  purchasePrice: b.purchasePrice,
  purchaseDate: b.purchaseDate,
  store: b.store,
  accords: b.accords,
  notes: b.notes,
);

/// Jadwal pengingat: [kReminderPickDays] hari berisi parfum pilihan, lalu
/// [kReminderGenericDays] hari berisi teks umum. Kosong bila tidak ada botol
/// aktif. Hari ini dilewati bila jamnya sudah lewat atau sudah ada pemakaian.
List<PlannedReminder> planReminders({
  required List<BottleSnapshot> bottles,
  required Map<int, Set<Occasion>> userChoices,
  required Map<int, Seasons> seasons,
  required DateTime now,
  required ReminderTime time,
}) {
  var sim = [
    for (final b in bottles)
      if (b.isActive) b,
  ];
  if (sim.isEmpty) return const [];

  DateTime at(int dayOffset) => DateTime(
    now.year,
    now.month,
    now.day + dayOffset,
    time.hour,
    time.minute,
  );

  final usedToday = sim.any(
    (b) => b.lastUsedAt != null && _sameDay(b.lastUsedAt!, now),
  );
  final start = (!usedToday && at(0).isAfter(now)) ? 0 : 1;

  final plan = <PlannedReminder>[];
  for (var i = 0; i < kReminderPickDays + kReminderGenericDays; i++) {
    final when = at(start + i);
    final id = reminderIdFor(when);
    if (i >= kReminderPickDays) {
      plan.add(
        PlannedReminder(
          id: id,
          at: when,
          title: kReminderGenericTitle,
          body: kReminderGenericBody,
        ),
      );
      continue;
    }
    final result = pickForToday(
      bottles: sim,
      userChoices: userChoices,
      occasion: null,
      now: when,
      limit: 1,
      dayPart: dayPartOf(when),
      seasons: seasons,
    );
    if (result.picks.isEmpty) {
      plan.add(
        PlannedReminder(
          id: id,
          at: when,
          title: kReminderGenericTitle,
          body: kReminderGenericBody,
        ),
      );
      continue;
    }
    final pick = result.picks.first;
    plan.add(
      PlannedReminder(
        id: id,
        at: when,
        title: 'Hari ini: ${pick.bottle.perfumeName}',
        body: pick.reason,
        bottleId: pick.bottle.bottleId,
      ),
    );
    sim = [
      for (final b in sim)
        b.bottleId == pick.bottle.bottleId ? _usedAt(b, when) : b,
    ];
  }
  return plan;
}
