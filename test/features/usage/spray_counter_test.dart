import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/features/usage/domain/depletion.dart';
import 'package:parfum_application_1/features/usage/ui/depletion_label.dart';
import 'package:parfum_application_1/features/usage/ui/spray_counter.dart';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  testWidgets('counts sprays, shows ml, and saves the count', (tester) async {
    int? saved;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SprayCounter(
            mlPerSpray: 0.1,
            earliest: DateTime(2026, 1, 1),
            onSave: (sprays, at) async => saved = sprays,
          ),
        ),
      ),
    );

    final save = find.widgetWithText(FilledButton, 'Simpan');
    expect(tester.widget<FilledButton>(save).onPressed, isNull);

    for (var i = 0; i < 4; i++) {
      await tester.tap(find.byKey(const Key('sprayButton')));
      await tester.pump();
    }
    expect(find.text('4 semprot ≈ 0,4 ml'), findsOneWidget);

    await tester.tap(find.byKey(const Key('minusButton')));
    await tester.pump();
    expect(find.text('3 semprot ≈ 0,3 ml'), findsOneWidget);

    await tester.tap(save);
    await tester.pump();
    expect(saved, 3);
  });

  test('describeDepletion phrases estimates in Indonesian', () {
    final now = DateTime(2026, 11, 13);
    expect(describeDepletion(null), 'Belum bisa diperkirakan');
    expect(
      describeDepletion(
        DepletionEstimate(
          daysLeft: 120,
          date: now.add(const Duration(days: 120)),
          rough: false,
        ),
      ),
      '±4 bulan lagi (Mar 2027)',
    );
    expect(
      describeDepletion(
        DepletionEstimate(
          daysLeft: 20,
          date: DateTime(2026, 12, 3),
          rough: true,
        ),
      ),
      '±20 hari lagi (3 Des 2026) · perkiraan kasar',
    );
  });
}
