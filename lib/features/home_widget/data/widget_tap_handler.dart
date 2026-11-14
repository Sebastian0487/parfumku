import '../../../core/db/app_database.dart';
import '../../collection/data/collection_repository.dart';
import '../../usage/data/usage_repository.dart';
import '../domain/widget_rows.dart';

Future<bool> handleWidgetTap(Uri? uri, AppDatabase db) async {
  final bottleId = bottleIdFromUri(uri);
  if (bottleId == null) return false;
  final bottles = await CollectionRepository(db).watchBottleSnapshots().first;
  final bottle = bottles.where((b) => b.bottleId == bottleId).firstOrNull;
  if (bottle == null || !bottle.isActive) return false;
  await UsageRepository(db).logSprays(bottleId, 1);
  return true;
}
