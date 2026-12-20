import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/catalog/catalog_database.dart';
import 'package:parfum_application_1/core/catalog/catalog_repository.dart';
import 'package:parfum_application_1/core/db/app_database.dart';
import 'package:parfum_application_1/core/db/db_providers.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/core/theme/app_theme.dart';
import 'package:parfum_application_1/features/recommendation/domain/ranking.dart';
import 'package:parfum_application_1/features/recommendation/ui/recommendation_providers.dart';

import '../../tool/catalog/catalog_builder.dart';

class TestDbs {
  TestDbs._(this.app, this.catalog);

  final AppDatabase app;
  final CatalogDatabase catalog;

  static Future<TestDbs> create({List<BuiltPerfume>? catalogItems}) async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final app = AppDatabase(NativeDatabase.memory());
    final catalog = CatalogDatabase(NativeDatabase.memory());
    await writeCatalog(catalog, catalogItems ?? defaultCatalogItems());
    return TestDbs._(app, catalog);
  }

  List<Override> get overrides => [
    appDatabaseProvider.overrideWithValue(app),
    catalogRepositoryProvider.overrideWith(
      (ref) async => CatalogRepository(catalog),
    ),
    rankingRunnerProvider.overrideWithValue(
      (job) => rankIdeas(
        job,
        ({required withNotes}) =>
            CatalogRepository(catalog).loadRecommendationCandidates(
              withNotes: withNotes,
            ),
      ),
    ),
  ];

  Future<void> close() async {
    await app.close();
    await catalog.close();
  }
}

List<BuiltPerfume> defaultCatalogItems() => [
  BuiltPerfume(
    name: 'Sauvage',
    brand: 'Dior',
    gender: 'male',
    ratingCount: 25000,
    brandGroup: BrandGroup.designer,
    accords: const ['citrus', 'aromatic', 'fresh spicy'],
    notes: const {
      NoteLayer.top: ['bergamot', 'pepper'],
    },
  )..isPopular = true,
];

Widget wrapScreen(TestDbs dbs, Widget child) => ProviderScope(
  overrides: dbs.overrides,
  child: MaterialApp(theme: buildAppTheme(), home: child),
);

Future<void> settleDb(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 30)),
    );
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

Future<void> finish(WidgetTester tester, TestDbs dbs) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(Duration.zero);
  await tester.runAsync(dbs.close);
}

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void useTallScreen(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 3000);
  tester.view.devicePixelRatio = 2.5;
  addTearDown(tester.view.reset);
}
