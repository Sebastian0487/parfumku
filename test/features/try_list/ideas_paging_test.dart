import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/try_list/ui/try_screen.dart';

import '../../../tool/catalog/catalog_builder.dart';
import '../../helpers/test_app.dart';
import '../today/today_card_test.dart' show addOwned;
import 'try_screen_test.dart' show pumpUntil;

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  testWidgets('ideas show 5 at a time until they run out', (tester) async {
    tester.view.physicalSize = const Size(1080, 12000);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    final dbs = (await tester.runAsync(
      () => TestDbs.create(
        catalogItems: [
          for (var i = 0; i < 12; i++)
            BuiltPerfume(
              name: 'Citrus $i',
              brand: 'Merek',
              gender: 'unisex',
              ratingCount: 50,
              brandGroup: BrandGroup.designer,
              accords: const ['citrus'],
              notes: const {},
            )..isPopular = true,
        ],
      ),
    ))!;
    await tester.runAsync(() => addOwned(dbs, 'Milikku', ['citrus']));
    await tester.pumpWidget(wrapScreen(dbs, const TryScreen()));
    await pumpUntil(tester, find.text('Tampilkan 5 lagi'));

    expect(find.text('+ Mau dicoba'), findsNWidgets(5));

    await tester.tap(find.text('Tampilkan 5 lagi'));
    await tester.pumpAndSettle();
    expect(find.text('+ Mau dicoba'), findsNWidgets(10));
    expect(find.text('Tampilkan 2 lagi'), findsOneWidget);

    await tester.tap(find.text('Tampilkan 2 lagi'));
    await tester.pumpAndSettle();
    expect(find.text('+ Mau dicoba'), findsNWidgets(12));
    expect(find.textContaining('Tampilkan'), findsNothing);
    expect(find.text('Itu semua ide untuk saat ini'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Pria'));
    await pumpUntil(tester, find.text('Tampilkan 5 lagi'));
    expect(find.text('+ Mau dicoba'), findsNWidgets(5));

    await finish(tester, dbs);
  });
}
