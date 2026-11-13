import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/app/app.dart';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  testWidgets('shell shows four tabs and navigates to Koleksi', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: App()));
    await tester.pumpAndSettle();

    for (final label in ['Beranda', 'Koleksi', 'Rekomendasi', 'Keuangan']) {
      expect(find.text(label), findsWidgets);
    }

    await tester.tap(find.descendant(
        of: find.byType(NavigationBar), matching: find.text('Koleksi')));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Koleksi'), findsOneWidget);
  });
}
