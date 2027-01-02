import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../data/reminder_platform.dart';
import '../data/reminder_scheduler.dart';
import '../domain/reminder_planner.dart';

final reminderSchedulerProvider = Provider<ReminderScheduler>(
  (ref) => createReminderScheduler(),
);

final reminderEnabledProvider = StreamProvider<bool>(
  (ref) => ref.watch(settingsRepositoryProvider).watchReminderEnabled(),
);

final reminderTimeProvider = StreamProvider<ReminderTime>(
  (ref) => ref.watch(settingsRepositoryProvider).watchReminderTime(),
);
