import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/today/ui/today_card.dart';

import '../../helpers/test_app.dart';

Future<void> addOwned(TestDbs dbs, String name, List<String> accords) async {
  final repo = CollectionRepository(dbs.app);
  final id = await repo.addPerfume(
    name: name,
    brand: 'Merek',
    brandGroup: BrandGroup.lokal,
    accordsOrdered: accords,
    notes: const {},
  );
  await repo.addBottle(
    perfumeId: id,
    sizeMl: 100,
    initialMl: 100,
    startedAt: DateTime(2026, 1, 1),
  );
}

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  testWidgets('occasion chips filter the suggestions', (tester) async {
    useTallScreen(tester);
    final dbs = (await tester.runAsync(TestDbs.create))!;
    await tester.runAsync(() async {
      await addOwned(dbs, 'Citrus', ['citrus']);
      await addOwned(dbs, 'Vanila', ['vanilla']);
    });
    await tester.pumpWidget(wrapScreen(dbs, const Scaffold(body: TodayCard())));
    await settleDb(tester);

    expect(find.text('Pakai apa hari ini?'), findsOneWidget);
    expect(find.text('Citrus'), findsOneWidget);
    expect(find.text('Vanila'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Kencan'));
    await settleDb(tester);
    expect(find.text('Vanila'), findsOneWidget);
    expect(find.text('Citrus'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Bebas'));
    await settleDb(tester);
    expect(find.text('Citrus'), findsOneWidget);

    await finish(tester, dbs);
  });
}
