import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/recap/domain/recap.dart';
import 'package:parfum_application_1/features/recap/ui/recap_home_card.dart';
import 'package:parfum_application_1/features/recap/ui/recap_screen.dart';
import 'package:parfum_application_1/features/usage/data/usage_repository.dart';

import '../../helpers/test_app.dart';
import '../today/today_card_test.dart' show addOwned;
import '../try_list/try_screen_test.dart' show pumpUntil;

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  testWidgets('story shows the period, totals and period navigation', (
    tester,
  ) async {
    useTallScreen(tester);
    final now = DateTime.now();
    final period = RecapPeriod.month(now.year, now.month);
    final dbs = (await tester.runAsync(TestDbs.create))!;
    await tester.runAsync(() async {
      await addOwned(dbs, 'Vanila', ['vanilla']);
      final bottle = (await CollectionRepository(
        dbs.app,
      ).watchBottleSnapshots().first).single;
      await UsageRepository(dbs.app).logSprays(bottle.bottleId, 5, at: now);
    });

    await tester.pumpWidget(wrapScreen(dbs, RecapScreen(period: period)));
    await pumpUntil(tester, find.text('Rekap Parfumku'));
    expect(find.text(period.label), findsWidgets);

    final next = tester.widget<IconButton>(find.byKey(const Key('recapNext')));
    expect(next.onPressed, isNull);

    await tester.drag(find.byType(PageView), const Offset(-600, 0));
    await pumpUntil(tester, find.text('5 semprot'));

    await tester.tap(find.byKey(const Key('recapPrevious')));
    await pumpUntil(
      tester,
      find.text('Belum ada cukup data untuk periode ini'),
    );
    expect(find.text(period.previous.label), findsOneWidget);

    await finish(tester, dbs);
  });

  testWidgets('home card offers the right period', (tester) async {
    final dbs = (await tester.runAsync(TestDbs.create))!;
    await tester.pumpWidget(
      wrapScreen(dbs, const Scaffold(body: RecapHomeCard())),
    );
    await tester.pump();
    final offer = homeRecapOffer(DateTime.now());
    final expected = offer.ready
        ? 'Rekap ${offer.period.label} sudah siap! 🎉'
        : 'Rekap ${offer.period.label}';
    expect(find.text(expected), findsOneWidget);
    await finish(tester, dbs);
  });
}
