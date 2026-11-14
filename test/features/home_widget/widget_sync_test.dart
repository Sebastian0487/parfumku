import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/home_widget/data/widget_pusher.dart';
import 'package:parfum_application_1/features/home_widget/ui/widget_sync.dart';
import 'package:parfum_application_1/features/usage/data/usage_repository.dart';

import '../../helpers/test_app.dart';
import '../today/today_card_test.dart' show addOwned;
import '../try_list/try_screen_test.dart' show pumpUntil;

class _RecordingPusher implements WidgetPusher {
  final pushes = <Map<String, Object>>[];

  @override
  Future<void> push(Map<String, Object> data) async => pushes.add(data);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('pushes fresh widget data when usage changes', (tester) async {
    final dbs = (await tester.runAsync(TestDbs.create))!;
    final pusher = _RecordingPusher();
    final bottleId = (await tester.runAsync(() async {
      await addOwned(dbs, 'Orgsm', ['fruity']);
      return (await CollectionRepository(
        dbs.app,
      ).watchBottleSnapshots().first).single.bottleId;
    }))!;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...dbs.overrides,
          widgetPusherProvider.overrideWithValue(pusher),
        ],
        child: const MaterialApp(home: WidgetSync(child: SizedBox())),
      ),
    );
    final named = find.byType(SizedBox);
    await pumpUntil(tester, named);
    for (var i = 0; i < 40 && pusher.pushes.isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 25)),
      );
      await tester.pump();
    }
    expect(pusher.pushes.last['row0_name'], 'Orgsm');
    expect(pusher.pushes.last['row0_today'], 0);

    await tester.runAsync(
      () => UsageRepository(dbs.app).logSprays(bottleId, 2),
    );
    for (var i = 0; i < 40 && pusher.pushes.last['row0_today'] == 0; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 25)),
      );
      await tester.pump();
    }
    expect(pusher.pushes.last['row0_today'], 2);

    await finish(tester, dbs);
  });

  test('HomeWidgetPusher survives a missing native plugin', () async {
    await HomeWidgetPusher().push({'count': 0});
  });
}
