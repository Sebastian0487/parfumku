import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/home_widget/domain/widget_rows.dart';
import 'package:parfum_application_1/features/usage/domain/usage_entry.dart';

import '../../helpers/snapshots.dart';

UsageEntryWithBottle _use(int bottle, DateTime at, int sprays) =>
    UsageEntryWithBottle(
      entry: UsageEntry(id: 0, sprays: sprays, ml: sprays * 0.1, usedAt: at),
      bottleId: bottle,
      perfumeId: bottle,
    );

void main() {
  final now = DateTime(2026, 11, 14, 9);

  test('rows follow quick-spray order, max three, active only', () {
    final rows = buildWidgetRows(
      bottles: [
        snap(bottleId: 1, name: 'A'),
        snap(bottleId: 2, name: 'B'),
        snap(bottleId: 3, name: 'C'),
        snap(bottleId: 4, name: 'D'),
        snap(bottleId: 5, name: 'Sold', status: BottleStatus.sold),
      ],
      last30Days: [
        _use(4, DateTime(2026, 11, 10), 9),
        _use(2, DateTime(2026, 11, 13), 5),
        _use(5, DateTime(2026, 11, 13), 50),
      ],
      now: now,
    );
    expect(rows.map((r) => r.name), ['D', 'B', 'A']);
  });

  test('todaySprays counts only today', () {
    final rows = buildWidgetRows(
      bottles: [snap(bottleId: 1, name: 'A')],
      last30Days: [
        _use(1, DateTime(2026, 11, 13, 23, 59), 4),
        _use(1, DateTime(2026, 11, 14, 0, 0), 2),
        _use(1, DateTime(2026, 11, 14, 8), 1),
      ],
      now: now,
    );
    expect(rows.single.todaySprays, 3);
  });

  test('widgetData keys', () {
    expect(widgetData(const []), {'count': 0});
    expect(
      widgetData(const [WidgetRow(bottleId: 7, name: 'Orgsm', todaySprays: 2)]),
      {'count': 1, 'row0_id': 7, 'row0_name': 'Orgsm', 'row0_today': 2},
    );
  });

  test('spray URIs', () {
    expect(sprayUri(7).toString(), 'parfumku://spray?bottle=7');
    expect(bottleIdFromUri(sprayUri(7)), 7);
    expect(bottleIdFromUri(Uri.parse('parfumku://spray?bottle=abc')), isNull);
    expect(bottleIdFromUri(Uri.parse('parfumku://other?bottle=7')), isNull);
    expect(bottleIdFromUri(null), isNull);
  });
}
