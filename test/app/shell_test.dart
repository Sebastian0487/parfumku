import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/app/app.dart';

import '../helpers/test_app.dart';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  testWidgets('shell shows four tabs and navigates to Koleksi', (tester) async {
    final dbs = (await tester.runAsync(TestDbs.create))!;
    await tester.pumpWidget(
      ProviderScope(overrides: dbs.overrides, child: const App()),
    );
    await tester.pumpAndSettle();

    for (final label in ['Beranda', 'Koleksi', 'Rekomendasi', 'Keuangan']) {
      expect(find.text(label), findsWidgets);
    }

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Koleksi'),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Koleksi'), findsOneWidget);
    expect(
      find.text('Belum ada parfum. Tambah parfum pertama Anda.'),
      findsOneWidget,
    );

    await finish(tester, dbs);
  });
}
