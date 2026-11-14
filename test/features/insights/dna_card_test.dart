import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/insights/domain/scent_dna.dart';
import 'package:parfum_application_1/features/insights/ui/dna_card.dart';
import 'package:parfum_application_1/features/insights/ui/dna_wheel.dart';

void main() {
  final ScentDna dna = (
    slices: [
      (accord: 'vanilla', share: 0.4, family: ScentFamily.manis),
      (accord: 'amber', share: 0.35, family: ScentFamily.hangat),
      (accord: 'lainnya', share: 0.25, family: null),
    ],
    sentence:
        'Kamu pencinta aroma manis & hangat, paling sering memakai parfum di malam hari.',
  );

  Future<void> pump(WidgetTester tester, Widget child) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );

  testWidgets('full card shows wheel, sentence and legend', (tester) async {
    await pump(tester, DnaCard(dna: dna));
    expect(find.byType(DnaWheel), findsOneWidget);
    expect(find.text(dna.sentence), findsOneWidget);
    expect(find.text('vanilla · 40%'), findsOneWidget);
    expect(find.text('lainnya · 25%'), findsOneWidget);
  });

  testWidgets('compact card hides the legend', (tester) async {
    await pump(tester, DnaCard(dna: dna, compact: true));
    expect(find.text(dna.sentence), findsOneWidget);
    expect(find.text('vanilla · 40%'), findsNothing);
  });
}
