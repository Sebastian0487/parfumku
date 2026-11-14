import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/try_list/data/try_repository.dart';
import 'package:parfum_application_1/features/try_list/domain/try_item.dart';
import 'package:parfum_application_1/features/try_list/ui/try_screen.dart';

import '../../../tool/catalog/catalog_builder.dart';
import '../../helpers/test_app.dart';
import '../today/today_card_test.dart' show addOwned;

List<BuiltPerfume> _catalog() => [
  BuiltPerfume(
    name: 'Fresh Lokal',
    brand: 'Lokalan',
    ratingCount: 0,
    brandGroup: BrandGroup.lokal,
    accords: const ['citrus', 'fresh'],
    notes: const {},
    accordsInferred: true,
  )..isPopular = true,
  BuiltPerfume(
    name: 'Citrus Two',
    brand: 'Designer',
    ratingCount: 500,
    brandGroup: BrandGroup.designer,
    accords: const ['citrus'],
    notes: const {},
  )..isPopular = true,
];

Future<TestDbs> _setUp(WidgetTester tester) async {
  useTallScreen(tester);
  final dbs = (await tester.runAsync(
    () => TestDbs.create(catalogItems: _catalog()),
  ))!;
  await tester.runAsync(() => addOwned(dbs, 'Milikku', ['citrus']));
  return dbs;
}

Future<void> pumpUntil(
  WidgetTester tester,
  Finder finder, {
  bool present = true,
}) async {
  for (var i = 0; i < 60; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 25)),
    );
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty == present) {
      await tester.pump(const Duration(milliseconds: 500));
      return;
    }
  }
  fail('timed out waiting for $finder (present: $present)');
}

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  testWidgets('idea → add to try list → disappears from ideas', (tester) async {
    final dbs = await _setUp(tester);
    await tester.pumpWidget(wrapScreen(dbs, const TryScreen()));
    await pumpUntil(tester, find.text('Fresh Lokal'));

    expect(find.text('aroma diperkirakan dari notes'), findsOneWidget);
    expect(find.text('Mau dicoba (0)'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.widgetWithText(Card, 'Fresh Lokal'),
        matching: find.text('+ Mau dicoba'),
      ),
    );
    await pumpUntil(tester, find.text('Mau dicoba (1)'));
    await pumpUntil(tester, find.text('Fresh Lokal'), present: false);
    expect(find.text('Citrus Two'), findsOneWidget);

    await tester.tap(find.text('Mau dicoba (1)'));
    await pumpUntil(tester, find.text('Fresh Lokal'));
    expect(find.text('Belum dicoba'), findsWidgets);

    await finish(tester, dbs);
  });

  testWidgets('verdict, note, filters and missing catalog entries', (
    tester,
  ) async {
    final dbs = await _setUp(tester);
    final catalogId = (await tester.runAsync(() async {
      final repo = TryRepository(dbs.app);
      final id = (await dbs.catalog.select(dbs.catalog.catalogPerfumes).get())
          .firstWhere((r) => r.name == 'Fresh Lokal')
          .id;
      await repo.add(id);
      return id;
    }))!;
    expect(catalogId, isNonZero);

    await tester.pumpWidget(wrapScreen(dbs, const TryScreen()));
    await pumpUntil(tester, find.text('Mau dicoba (1)'));
    await tester.tap(find.text('Mau dicoba (1)'));
    await pumpUntil(tester, find.text('Fresh Lokal'));

    await tester.tap(find.text('Tandai'));
    await pumpUntil(tester, find.widgetWithText(ChoiceChip, '👍 Suka'));
    await tester.tap(find.widgetWithText(ChoiceChip, '👍 Suka'));
    await tester.pump();
    await tester.enterText(find.byKey(const Key('verdictNoteField')), 'lembut');
    await tester.tap(find.text('Simpan'));
    await pumpUntil(tester, find.text('lembut'));
    expect(find.textContaining('👍 Suka'), findsWidgets);

    await tester.tap(find.text('Belum dicoba').last);
    await pumpUntil(tester, find.text('Tidak ada parfum di filter ini.'));
    await tester.tap(find.text('Disukai'));
    await pumpUntil(tester, find.text('lembut'));

    await tester.tap(find.text('Semua'));
    await tester.runAsync(() => TryRepository(dbs.app).add(99999));
    await pumpUntil(tester, find.text('Parfum tidak ditemukan di katalog'));
    await tester.tap(
      find.descendant(
        of: find.widgetWithText(Card, 'Parfum tidak ditemukan di katalog'),
        matching: find.text('Hapus'),
      ),
    );
    await pumpUntil(
      tester,
      find.text('Parfum tidak ditemukan di katalog'),
      present: false,
    );

    await finish(tester, dbs);
  });

  testWidgets('"Sudah beli": cancel changes nothing, saving marks bought', (
    tester,
  ) async {
    final dbs = await _setUp(tester);
    await tester.runAsync(() async {
      final id = (await dbs.catalog.select(dbs.catalog.catalogPerfumes).get())
          .firstWhere((r) => r.name == 'Fresh Lokal')
          .id;
      final repo = TryRepository(dbs.app);
      await repo.add(id);
      final item = (await repo.watchAll().first).single;
      await repo.setVerdict(item.id, TryVerdict.like);
    });
    await tester.pumpWidget(wrapScreen(dbs, const TryScreen()));
    await pumpUntil(tester, find.text('Mau dicoba (1)'));
    await tester.tap(find.text('Mau dicoba (1)'));
    await pumpUntil(tester, find.text('Sudah beli'));

    await tester.tap(find.text('Sudah beli'));
    await pumpUntil(tester, find.byKey(const Key('sizeField')));
    await tester.pageBack();
    await pumpUntil(tester, find.text('Sudah beli'));
    final cancelled = await tester.runAsync(
      () => TryRepository(dbs.app).watchAll().first,
    );
    expect(cancelled!.single.boughtAt, isNull);

    await tester.tap(find.text('Sudah beli'));
    await pumpUntil(tester, find.byKey(const Key('sizeField')));
    await tester.enterText(find.byKey(const Key('sizeField')), '50');
    await tapVisible(tester, find.byKey(const Key('saveBottleButton')));
    await pumpUntil(tester, find.textContaining('Sudah dibeli'));
    final bought = await tester.runAsync(
      () => TryRepository(dbs.app).watchAll().first,
    );
    expect(bought!.single.boughtAt, isNotNull);

    await finish(tester, dbs);
  });
}
