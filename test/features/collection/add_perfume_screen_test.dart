import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/collection/ui/add_perfume_screen.dart';

import '../../helpers/test_app.dart';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  late TestDbs dbs;
  setUp(() async => dbs = await TestDbs.create());
  tearDown(() => dbs.close());

  Future<void> pumpScreen(WidgetTester tester) async {
    useTallScreen(tester);
    await tester.pumpWidget(wrapScreen(dbs, const AddPerfumeScreen()));
    await tester.pumpAndSettle();
  }

  testWidgets('adds a perfume from the catalog with its accords', (
    tester,
  ) async {
    await pumpScreen(tester);

    await tester.enterText(find.byKey(const Key('catalogSearchField')), 'sauv');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sauvage'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(TextFormField, '0,1'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('sizeField')), '100');
    await tapVisible(tester, find.byKey(const Key('saveBottleButton')));

    final snapshots = await tester.runAsync(
      () => CollectionRepository(dbs.app).watchBottleSnapshots().first,
    );
    final s = snapshots!.single;
    expect(s.perfumeName, 'Sauvage');
    expect(s.catalogId, isNotNull);
    expect(s.sizeMl, 100);
    expect(s.remainingMl, 100);
    expect(s.accords.first, const AccordWeight('citrus', 1.0));
  });

  testWidgets('adds a manual perfume with ordered accords', (tester) async {
    await pumpScreen(tester);

    await tester.tap(find.text('Tidak ketemu? Tambah manual'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('manualNameField')), 'Orgsm');
    await tester.enterText(find.byKey(const Key('manualBrandField')), 'HMNS');
    await tester.tap(find.widgetWithText(ChoiceChip, 'Lokal'));
    await tester.pump();
    await tester.tap(find.widgetWithText(FilterChip, 'woody'));
    await tester.pump();
    await tester.tap(find.widgetWithText(FilterChip, 'sweet'));
    await tester.pump();
    await tester.enterText(find.byKey(const Key('sizeField')), '50');
    await tapVisible(tester, find.byKey(const Key('saveBottleButton')));

    final snapshots = await tester.runAsync(
      () => CollectionRepository(dbs.app).watchBottleSnapshots().first,
    );
    final s = snapshots!.single;
    expect(s.brand, 'HMNS');
    expect(s.brandGroup, BrandGroup.lokal);
    expect(s.catalogId, isNull);
    expect(s.accords, [
      const AccordWeight('woody', 1.0),
      const AccordWeight('sweet', 0.8),
    ]);
  });

  testWidgets('invalid size shows an error and saves nothing', (tester) async {
    await pumpScreen(tester);

    await tester.enterText(find.byKey(const Key('catalogSearchField')), 'sauv');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sauvage'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('sizeField')), 'abc');
    await tapVisible(tester, find.byKey(const Key('saveBottleButton')));

    expect(find.text('Masukkan angka yang valid'), findsOneWidget);
    final snapshots = await tester.runAsync(
      () => CollectionRepository(dbs.app).watchBottleSnapshots().first,
    );
    expect(snapshots, isEmpty);
  });
}
