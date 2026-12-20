import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/core/theme/app_theme.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/today/ui/today_card.dart';
import 'package:parfum_application_1/features/weather/domain/weather_models.dart';
import 'package:parfum_application_1/features/weather/ui/weather_providers.dart';

import '../../helpers/test_app.dart';

class FakeWeatherController extends WeatherController {
  FakeWeatherController(this.initial);

  final WeatherState initial;
  int enableCalls = 0;

  @override
  Future<WeatherState> build() async => initial;

  @override
  Future<EnableResult> enable() async {
    enableCalls++;
    return EnableResult.ok;
  }
}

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

List<HourlyWeather> hoursOf(
  DateTime day, {
  required double temp,
  int rainyHours = 0,
}) => [
  for (var h = 0; h < 24; h++)
    HourlyWeather(
      time: DateTime(day.year, day.month, day.day, h),
      tempC: temp,
      humidity: 60,
      precipMm: h < rainyHours ? 1.0 : 0.0,
    ),
];

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  final now = DateTime(2026, 12, 20, 9);
  final tomorrow = DateTime(2026, 12, 21);

  WeatherState active({bool withTomorrow = true}) => WeatherState(
    enabled: true,
    location: const GeoPoint(-6.21, 106.85),
    fetchedAt: now,
    hours: [
      ...hoursOf(now, temp: 24, rainyHours: 18),
      if (withTomorrow) ...hoursOf(tomorrow, temp: 26),
    ],
  );

  Future<void> pumpCard(
    WidgetTester tester,
    TestDbs dbs,
    FakeWeatherController controller,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...dbs.overrides,
          weatherNowProvider.overrideWithValue(() => now),
          weatherControllerProvider.overrideWith(() => controller),
        ],
        child: MaterialApp(
          theme: buildAppTheme(),
          home: const Scaffold(body: TodayCard()),
        ),
      ),
    );
    await settleDb(tester);
  }

  testWidgets('shows the enable tile when weather is off', (tester) async {
    useTallScreen(tester);
    final dbs = (await tester.runAsync(TestDbs.create))!;
    final controller = FakeWeatherController(WeatherState.off);
    await pumpCard(tester, dbs, controller);

    expect(find.text('Sesuaikan dengan cuaca'), findsOneWidget);
    expect(find.text('Besok'), findsNothing);

    await tester.tap(find.text('Sesuaikan dengan cuaca'));
    await tester.pumpAndSettle();
    expect(find.text('Nyalakan'), findsOneWidget);
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(controller.enableCalls, 0);

    await tester.tap(find.text('Sesuaikan dengan cuaca'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nyalakan'));
    await tester.pumpAndSettle();
    expect(controller.enableCalls, 1);

    await finish(tester, dbs);
  });

  testWidgets('shows today and tomorrow tabs with the weather headline', (
    tester,
  ) async {
    useTallScreen(tester);
    final dbs = (await tester.runAsync(TestDbs.create))!;
    await pumpCard(tester, dbs, FakeWeatherController(active()));

    expect(find.text('Hari ini'), findsOneWidget);
    expect(find.text('Besok'), findsOneWidget);
    expect(find.text('Hujan hampir seharian · 24 °C'), findsOneWidget);
    expect(find.textContaining('Disesuaikan dengan waktu'), findsNothing);

    await tester.tap(find.text('Besok'));
    await settleDb(tester);
    expect(find.text('Cerah · 26 °C'), findsOneWidget);

    await finish(tester, dbs);
  });

  testWidgets('tomorrow tab is hidden when only today has data', (
    tester,
  ) async {
    useTallScreen(tester);
    final dbs = (await tester.runAsync(TestDbs.create))!;
    await pumpCard(
      tester,
      dbs,
      FakeWeatherController(active(withTomorrow: false)),
    );

    expect(find.text('Hujan hampir seharian · 24 °C'), findsOneWidget);
    expect(find.text('Besok'), findsNothing);

    await finish(tester, dbs);
  });

  testWidgets('rainy today puts the warm perfume first', (tester) async {
    useTallScreen(tester);
    final dbs = (await tester.runAsync(TestDbs.create))!;
    await tester.runAsync(() async {
      await addOwned(dbs, 'Citrus', ['citrus']);
      await addOwned(dbs, 'Vanila', ['vanilla']);
    });
    await pumpCard(tester, dbs, FakeWeatherController(active()));

    final first = tester.widgetList<ListTile>(find.byType(ListTile)).first;
    expect((first.title as Text).data, 'Vanila');

    await finish(tester, dbs);
  });
}
