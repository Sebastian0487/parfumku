import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../today/ui/today_providers.dart';
import '../domain/reminder_planner.dart';
import 'reminder_providers.dart';

const kReminderSyncDebounce = Duration(seconds: 1);

/// Menjaga jadwal pengingat sesuai pengaturan dan koleksi: dibuat ulang saat
/// aplikasi dibuka, pengaturan atau koleksi berubah.
class ReminderSync extends ConsumerStatefulWidget {
  const ReminderSync({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<ReminderSync> createState() => _ReminderSyncState();
}

class _ReminderSyncState extends ConsumerState<ReminderSync>
    with WidgetsBindingObserver {
  Timer? _debounce;
  bool _busy = false;
  bool _again = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _schedule();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _debounce?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _schedule();
  }

  void _schedule() {
    _debounce?.cancel();
    _debounce = Timer(kReminderSyncDebounce, _run);
  }

  Future<void> _run() async {
    if (_busy) {
      _again = true;
      return;
    }
    _busy = true;
    try {
      do {
        _again = false;
        await _sync();
      } while (_again && mounted);
    } finally {
      _busy = false;
    }
  }

  Future<void> _sync() async {
    if (!mounted) return;
    final scheduler = ref.read(reminderSchedulerProvider);
    if (!scheduler.supported) return;
    final enabled = ref.read(reminderEnabledProvider).value;
    if (enabled == null) return;
    if (!enabled) {
      await scheduler.replaceAll(const []);
      return;
    }
    final bottles = ref.read(bottleSnapshotsProvider).value;
    if (bottles == null) return;
    final seasons = await ref.read(todaySeasonsProvider.future);
    if (!mounted) return;
    await scheduler.replaceAll(
      planReminders(
        bottles: bottles,
        userChoices: ref.read(userOccasionsProvider).value ?? const {},
        seasons: seasons,
        now: DateTime.now(),
        time: ref.read(reminderTimeProvider).value ?? ReminderTime.defaultTime,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(bottleSnapshotsProvider, (_, _) => _schedule());
    ref.listen(userOccasionsProvider, (_, _) => _schedule());
    ref.listen(reminderEnabledProvider, (_, _) => _schedule());
    ref.listen(reminderTimeProvider, (_, _) => _schedule());
    return widget.child;
  }
}
