import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/theme/app_colors.dart';
import 'package:parfum_application_1/core/theme/app_theme.dart';
import 'package:parfum_application_1/core/theme/app_tokens.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  test('light palette equals the neutral tokens', () {
    const c = AppColors.light;
    expect(c.bg, AppTokens.bg);
    expect(c.surface, AppTokens.surface);
    expect(c.surfaceTint, AppTokens.surfaceTint);
    expect(c.ink, AppTokens.ink);
    expect(c.inkMuted, AppTokens.inkMuted);
    expect(c.inkFaint, AppTokens.inkFaint);
    expect(c.line, AppTokens.line);
    expect(c.brandText, AppTokens.brandDeep);
  });

  test('dark text colours are readable on every dark background', () {
    const c = AppColors.dark;
    for (final bg in [c.bg, c.surface, c.surfaceTint]) {
      expect(_contrast(c.ink, bg), greaterThanOrEqualTo(7));
      expect(_contrast(c.inkMuted, bg), greaterThanOrEqualTo(4.5));
      expect(_contrast(c.inkFaint, bg), greaterThanOrEqualTo(4.5));
      expect(_contrast(c.brandText, bg), greaterThanOrEqualTo(4.5));
      expect(_contrast(c.leafText, bg), greaterThanOrEqualTo(4.5));
      expect(_contrast(c.success, bg), greaterThanOrEqualTo(4.5));
      expect(_contrast(c.dangerText, bg), greaterThanOrEqualTo(4.5));
    }
  });

  test('both themes install the palette and match their brightness', () {
    final light = buildAppTheme();
    final dark = buildAppTheme(Brightness.dark);
    expect(light.brightness, Brightness.light);
    expect(dark.brightness, Brightness.dark);
    expect(light.extension<AppColors>(), AppColors.light);
    expect(dark.extension<AppColors>(), AppColors.dark);
    expect(dark.scaffoldBackgroundColor, AppColors.dark.bg);
  });

  testWidgets('context.colors falls back to light without the extension', (
    tester,
  ) async {
    late AppColors seen;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(),
        home: Builder(
          builder: (context) {
            seen = context.colors;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(seen, AppColors.light);
  });
}
