import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/today/data/occasion_repository.dart';
import 'package:parfum_application_1/features/today/domain/occasion.dart';
import 'package:parfum_application_1/features/today/ui/occasion_editor.dart';

import '../../helpers/test_app.dart';
import 'today_card_test.dart' show addOwned;

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  testWidgets('shows automatic occasions and saves the user choice', (
    tester,
  ) async {
    useTallScreen(tester);
    final dbs = (await tester.runAsync(TestDbs.create))!;
    final bottle = (await tester.runAsync(() async {
      await addOwned(dbs, 'Citrus', ['citrus']);
      return (await CollectionRepository(
        dbs.app,
      ).watchBottleSnapshots().first).single;
    }))!;
    await tester.pumpWidget(
      wrapScreen(dbs, Scaffold(body: OccasionEditor(bottle: bottle))),
    );
    await settleDb(tester);

    bool selected(String label) => tester
        .widget<FilterChip>(find.widgetWithText(FilterChip, label))
        .selected;
    expect(selected('Kerja'), isTrue);
    expect(selected('Santai'), isTrue);
    expect(selected('Malam'), isFalse);
    expect(find.text('otomatis'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilterChip, 'Malam'));
    await settleDb(tester);
    final saved = await tester.runAsync(
      () => OccasionRepository(dbs.app).watchAll().first,
    );
    expect(saved![bottle.perfumeId], {
      Occasion.kerja,
      Occasion.santai,
      Occasion.malam,
    });
    expect(find.text('otomatis'), findsNothing);

    await tester.tap(find.text('Kembalikan otomatis'));
    await settleDb(tester);
    final reset = await tester.runAsync(
      () => OccasionRepository(dbs.app).watchAll().first,
    );
    expect(reset!.containsKey(bottle.perfumeId), isFalse);
    expect(find.text('otomatis'), findsOneWidget);

    await finish(tester, dbs);
  });
}
