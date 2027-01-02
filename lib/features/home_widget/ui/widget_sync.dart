import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/db/open_app_database.dart';
import '../../collection/data/collection_repository.dart';
import '../../recommendation/ui/recommendation_providers.dart';
import '../../reminder/data/reminder_platform.dart';
import '../data/widget_pusher.dart';
import '../data/widget_tap_handler.dart';
import '../domain/widget_rows.dart';

class WidgetSync extends ConsumerWidget {
  const WidgetSync({super.key, required this.child});

  final Widget child;

  void _push(WidgetRef ref) {
    final bottles = ref.read(bottleSnapshotsProvider).value;
    final usage = ref.read(recentUsageProvider).value;
    if (bottles == null || usage == null) return;
    ref
        .read(widgetPusherProvider)
        .push(
          widgetData(
            buildWidgetRows(
              bottles: bottles,
              last30Days: usage,
              now: DateTime.now(),
            ),
          ),
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(bottleSnapshotsProvider, (_, _) => _push(ref));
    ref.listen(recentUsageProvider, (_, _) => _push(ref));
    return child;
  }
}

Future<void> pushWidgetFromDatabase(AppDatabase db, WidgetPusher pusher) async {
  final collection = CollectionRepository(db);
  final now = DateTime.now();
  final bottles = await collection.watchBottleSnapshots().first;
  final usage = await collection
      .watchUsageSince(now.subtract(const Duration(days: 30)))
      .first;
  await pusher.push(
    widgetData(buildWidgetRows(bottles: bottles, last30Days: usage, now: now)),
  );
}

@pragma('vm:entry-point')
Future<void> widgetBackgroundCallback(Uri? uri) async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = openAppDatabase();
  try {
    if (await handleWidgetTap(uri, db)) await cancelTodayReminder();
    await pushWidgetFromDatabase(db, HomeWidgetPusher());
  } finally {
    await db.close();
  }
}
