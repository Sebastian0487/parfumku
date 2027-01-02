import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/reminder/domain/reminder_planner.dart';

import '../../helpers/snapshots.dart';

void main() {
  final morning = DateTime(2026, 11, 14, 6, 0);
  const time = ReminderTime(7, 0);

  List<PlannedReminder> plan(List<BottleSnapshot> bottles, {DateTime? now}) =>
      planReminders(
        bottles: bottles,
        userChoices: const {},
        seasons: const {},
        now: now ?? morning,
        time: time,
      );

  test('no active bottle means no reminders', () {
    expect(plan([]), isEmpty);
    expect(plan([snap(status: BottleStatus.empty)]), isEmpty);
  });

  test('7 pick days then 7 generic days, one per calendar day', () {
    final p = plan([snap(name: 'A'), snap(name: 'B'), snap(name: 'C')]);
    expect(p, hasLength(kReminderPickDays + kReminderGenericDays));
    expect(p.first.at, DateTime(2026, 11, 14, 7, 0));
    expect(p.map((r) => r.id).toSet(), hasLength(p.length));
    for (var i = 0; i < p.length; i++) {
      expect(p[i].at, DateTime(2026, 11, 14 + i, 7, 0));
    }
    expect(p.take(kReminderPickDays).every((r) => r.bottleId != null), isTrue);
    expect(p.skip(kReminderPickDays).every((r) => r.bottleId == null), isTrue);
    expect(p.last.body, kReminderGenericBody);
  });

  test(
    'the same bottle is not picked on consecutive days when others exist',
    () {
      final p = plan([snap(name: 'A'), snap(name: 'B'), snap(name: 'C')]);
      final ids = p.take(3).map((r) => r.bottleId).toSet();
      expect(ids, hasLength(3));
    },
  );

  test('a single bottle is picked every day', () {
    final only = snap(name: 'Solo');
    final p = plan([only]);
    expect(p.take(kReminderPickDays).map((r) => r.bottleId).toSet(), {
      only.bottleId,
    });
  });

  test('starts tomorrow when today reminder time has passed', () {
    final p = plan([snap()], now: DateTime(2026, 11, 14, 9, 0));
    expect(p.first.at, DateTime(2026, 11, 15, 7, 0));
  });

  test('starts tomorrow when something was already used today', () {
    final used = snap(lastUsedAt: DateTime(2026, 11, 14, 5, 30));
    final p = plan([used, snap()]);
    expect(p.first.at, DateTime(2026, 11, 15, 7, 0));
  });

  test('title names the perfume and the payload carries the bottle id', () {
    final b = snap(name: 'Bleu');
    final first = plan([b]).first;
    expect(first.title, 'Hari ini: Bleu');
    expect(reminderBottleId(first.payload), b.bottleId);
    expect(first.payload.startsWith(kReminderPayloadPrefix), isTrue);
  });

  test('generic payload has no bottle id', () {
    final generic = plan([snap()]).last;
    expect(reminderBottleId(generic.payload), isNull);
    expect(generic.payload.startsWith(kReminderPayloadPrefix), isTrue);
  });

  test('reminderIdFor is the day number and ignores the time of day', () {
    expect(reminderIdFor(DateTime(2020, 1, 1, 23, 59)), 0);
    expect(reminderIdFor(DateTime(2020, 1, 2)), 1);
    expect(
      reminderIdFor(DateTime(2026, 11, 14, 6)),
      reminderIdFor(DateTime(2026, 11, 14, 22)),
    );
  });

  test('ReminderTime round-trips and rejects broken values', () {
    expect(ReminderTime.parse('07:05'), const ReminderTime(7, 5));
    expect(const ReminderTime(7, 5).toStorage(), '07:05');
    expect(ReminderTime.parse(null), ReminderTime.defaultTime);
    expect(ReminderTime.parse('25:00'), ReminderTime.defaultTime);
    expect(ReminderTime.parse('abc'), ReminderTime.defaultTime);
  });
}
