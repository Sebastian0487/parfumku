import '../domain/reminder_planner.dart';
import 'reminder_scheduler.dart';

class _NoReminders implements ReminderScheduler {
  @override
  bool get supported => false;

  @override
  Future<bool> requestPermission() async => false;

  @override
  Future<void> replaceAll(List<PlannedReminder> plan) async {}
}

ReminderScheduler createReminderScheduler() => _NoReminders();

Future<void> initReminders() async {}

Future<void> cancelTodayReminder() async {}
