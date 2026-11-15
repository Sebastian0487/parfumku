import 'package:flutter/material.dart';

import 'app_tokens.dart';

ThemeData buildAppTheme() {
  final scheme =
      ColorScheme.fromSeed(
        seedColor: AppTokens.pear,
        surface: AppTokens.paper,
      ).copyWith(
        primary: AppTokens.ink,
        onPrimary: AppTokens.paper,
        secondary: AppTokens.pear,
        onSecondary: AppTokens.ink,
        tertiary: AppTokens.blue,
        error: AppTokens.coral,
        surface: AppTokens.paper,
        onSurface: AppTokens.ink,
        onSurfaceVariant: AppTokens.inkMuted,
        surfaceContainerLowest: AppTokens.card,
        surfaceContainerLow: AppTokens.card,
        surfaceContainer: AppTokens.paper2,
        surfaceContainerHigh: AppTokens.paper2,
        outline: AppTokens.edge,
        outlineVariant: AppTokens.rule,
      );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: AppTokens.fontFamily,
    scaffoldBackgroundColor: AppTokens.paper,
  );

  final text = base.textTheme.apply(
    fontFamily: AppTokens.fontFamily,
    bodyColor: AppTokens.ink,
    displayColor: AppTokens.ink,
  );

  RoundedRectangleBorder stock() => RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AppTokens.radiusStock),
  );

  return base.copyWith(
    textTheme: text.copyWith(
      displaySmall: text.displaySmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -1,
      ),
      headlineMedium: text.headlineMedium?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: -0.6,
      ),
      titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w600),
      titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      bodyMedium: text.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
      bodyLarge: text.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppTokens.paper,
      foregroundColor: AppTokens.ink,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: AppTokens.card,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusLg),
        side: const BorderSide(color: AppTokens.rule),
      ),
      margin: EdgeInsets.zero,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppTokens.pear,
        foregroundColor: AppTokens.ink,
        minimumSize: const Size(48, 52),
        shape: stock(),
        textStyle: const TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppTokens.ink,
        minimumSize: const Size(48, 48),
        side: const BorderSide(color: AppTokens.edge, width: 1.5),
        shape: stock(),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppTokens.blue),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: AppTokens.card,
      selectedColor: AppTokens.ink,
      secondarySelectedColor: AppTokens.ink,
      side: const BorderSide(color: AppTokens.rule),
      labelStyle: const TextStyle(
        fontFamily: AppTokens.fontFamily,
        color: AppTokens.ink,
        fontWeight: FontWeight.w500,
      ),
      secondaryLabelStyle: const TextStyle(
        fontFamily: AppTokens.fontFamily,
        color: AppTokens.paper,
        fontWeight: FontWeight.w600,
      ),
      checkmarkColor: AppTokens.paper,
      shape: const StadiumBorder(),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (s) =>
              s.contains(WidgetState.selected) ? AppTokens.ink : AppTokens.card,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? AppTokens.paper
              : AppTokens.ink,
        ),
        side: const WidgetStatePropertyAll(BorderSide(color: AppTokens.rule)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppTokens.card,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTokens.inkMuted),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTokens.edge),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTokens.blue, width: 2),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppTokens.pear,
      foregroundColor: AppTokens.ink,
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: AppTokens.ink,
      contentTextStyle: TextStyle(
        fontFamily: AppTokens.fontFamily,
        color: AppTokens.paper,
        fontWeight: FontWeight.w500,
      ),
      actionTextColor: AppTokens.pear,
      behavior: SnackBarBehavior.floating,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppTokens.ink,
      linearTrackColor: AppTokens.rule,
    ),
    dividerTheme: const DividerThemeData(color: AppTokens.rule),
  );
}
