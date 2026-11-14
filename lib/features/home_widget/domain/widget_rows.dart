import '../../collection/domain/collection_models.dart';
import '../../home/domain/home_logic.dart';
import '../../usage/domain/usage_entry.dart';

const kWidgetRowLimit = 3;
const kSprayScheme = 'parfumku';
const kSprayHost = 'spray';

class WidgetRow {
  const WidgetRow({
    required this.bottleId,
    required this.name,
    required this.todaySprays,
  });

  final int bottleId;
  final String name;
  final int todaySprays;
}

bool _isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

List<WidgetRow> buildWidgetRows({
  required List<BottleSnapshot> bottles,
  required List<UsageEntryWithBottle> last30Days,
  required DateTime now,
  int limit = kWidgetRowLimit,
}) {
  final today = <int, int>{};
  for (final u in last30Days) {
    if (_isSameDay(u.entry.usedAt, now)) {
      today[u.bottleId] = (today[u.bottleId] ?? 0) + u.entry.sprays;
    }
  }
  return [
    for (final b in quickSprayOrder(bottles, last30Days).take(limit))
      WidgetRow(
        bottleId: b.bottleId,
        name: b.perfumeName,
        todaySprays: today[b.bottleId] ?? 0,
      ),
  ];
}

Map<String, Object> widgetData(List<WidgetRow> rows) => {
  'count': rows.length,
  for (var i = 0; i < rows.length; i++) ...{
    'row${i}_id': rows[i].bottleId,
    'row${i}_name': rows[i].name,
    'row${i}_today': rows[i].todaySprays,
  },
};

Uri sprayUri(int bottleId) => Uri(
  scheme: kSprayScheme,
  host: kSprayHost,
  queryParameters: {'bottle': '$bottleId'},
);

int? bottleIdFromUri(Uri? uri) {
  if (uri == null || uri.scheme != kSprayScheme || uri.host != kSprayHost) {
    return null;
  }
  return int.tryParse(uri.queryParameters['bottle'] ?? '');
}
