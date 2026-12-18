import 'package:flutter/material.dart';

import 'app_tokens.dart';

TextStyle _sans(double size, double lineHeight, FontWeight weight) => TextStyle(
  fontFamily: AppTokens.fontFamily,
  fontSize: size,
  height: lineHeight / size,
  fontWeight: weight,
);

TextStyle _display(double size, double lineHeight, double tracking) =>
    TextStyle(
      fontFamily: AppTokens.displayFamily,
      fontSize: size,
      height: lineHeight / size,
      fontWeight: FontWeight.w700,
      letterSpacing: tracking,
    );

ThemeData buildAppTheme() {
  final scheme =
      ColorScheme.fromSeed(
        seedColor: AppTokens.brand,
        surface: AppTokens.bg,
      ).copyWith(
        primary: AppTokens.brand,
        onPrimary: AppTokens.onBrand,
        primaryContainer: AppTokens.surfaceTint,
        onPrimaryContainer: AppTokens.brandDeep,
        secondary: AppTokens.leaf,
        onSecondary: AppTokens.onBrand,
        secondaryContainer: AppTokens.surfaceTint,
        onSecondaryContainer: AppTokens.brandDeep,
        tertiary: AppTokens.tangerine,
        onTertiary: AppTokens.onBrand,
        error: AppTokens.danger,
        onError: AppTokens.onBrand,
        surface: AppTokens.bg,
        onSurface: AppTokens.ink,
        onSurfaceVariant: AppTokens.inkMuted,
        surfaceContainerLowest: AppTokens.surface,
        surfaceContainerLow: AppTokens.surface,
        surfaceContainer: AppTokens.surfaceTint,
        surfaceContainerHigh: AppTokens.surfaceTint,
        surfaceContainerHighest: AppTokens.surfaceTint,
        outline: AppTokens.inkFaint,
        outlineVariant: AppTokens.line,
      );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: AppTokens.fontFamily,
    scaffoldBackgroundColor: AppTokens.bg,
  );

  final text = base.textTheme.apply(
    fontFamily: AppTokens.fontFamily,
    bodyColor: AppTokens.ink,
    displayColor: AppTokens.ink,
  );

  const pill = StadiumBorder();
  final cardShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AppTokens.radiusLg),
  );
  const softShadow = Color(0x330B8074);
  const glowShadow = Color(0x990B8074);

  OutlineInputBorder field(Color color, [double width = 1.5]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        borderSide: BorderSide(color: color, width: width),
      );

  return base.copyWith(
    textTheme: text.copyWith(
      displayLarge: _display(34, 40, -0.68),
      displayMedium: _display(34, 40, -0.68),
      displaySmall: _display(30, 36, -0.6),
      headlineLarge: _display(24, 30, -0.24),
      headlineMedium: _display(24, 30, -0.24),
      headlineSmall: _display(24, 30, -0.24),
      titleLarge: _sans(20, 28, FontWeight.w600),
      titleMedium: _sans(17, 24, FontWeight.w600),
      titleSmall: _sans(15, 22, FontWeight.w600),
      bodyLarge: _sans(15, 22, FontWeight.w400),
      bodyMedium: _sans(14, 22, FontWeight.w400),
      bodySmall: _sans(12, 18, FontWeight.w400),
      labelLarge: _sans(15, 20, FontWeight.w600),
      labelMedium: _sans(13, 18, FontWeight.w500),
      labelSmall: _sans(11, 16, FontWeight.w500),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppTokens.bg,
      foregroundColor: AppTokens.ink,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: _display(24, 30, -0.24).copyWith(color: AppTokens.ink),
    ),
    cardTheme: CardThemeData(
      elevation: 3,
      color: AppTokens.surface,
      shadowColor: softShadow,
      surfaceTintColor: Colors.transparent,
      shape: cardShape,
      margin: EdgeInsets.zero,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppTokens.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusXl),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppTokens.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppTokens.radiusXl),
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppTokens.brand,
        foregroundColor: AppTokens.onBrand,
        disabledBackgroundColor: AppTokens.surfaceTint,
        disabledForegroundColor: AppTokens.inkFaint,
        elevation: 4,
        shadowColor: glowShadow,
        minimumSize: const Size(48, AppTokens.sizeButton),
        padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingLg),
        shape: pill,
        textStyle: _sans(15, 20, FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppTokens.brandDeep,
        minimumSize: const Size(48, AppTokens.sizeButton),
        padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingLg),
        side: const BorderSide(color: AppTokens.brand, width: 1.5),
        shape: pill,
        textStyle: _sans(15, 20, FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppTokens.brandDeep,
        shape: pill,
        textStyle: _sans(15, 20, FontWeight.w600),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: AppTokens.ink),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: AppTokens.surface,
      selectedColor: AppTokens.brand,
      secondarySelectedColor: AppTokens.brand,
      disabledColor: AppTokens.surfaceTint,
      elevation: 2,
      pressElevation: 0,
      shadowColor: softShadow,
      selectedShadowColor: glowShadow,
      side: BorderSide.none,
      labelStyle: _sans(13, 18, FontWeight.w500).copyWith(
        color: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? AppTokens.onBrand
              : AppTokens.ink,
        ),
      ),
      secondaryLabelStyle: _sans(
        13,
        18,
        FontWeight.w500,
      ).copyWith(color: AppTokens.onBrand),
      iconTheme: IconThemeData(
        size: 18,
        color: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? AppTokens.onBrand
              : AppTokens.ink,
        ),
      ),
      checkmarkColor: AppTokens.onBrand,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      shape: pill,
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: AppTokens.brandDeep,
      unselectedLabelColor: AppTokens.inkMuted,
      indicatorColor: AppTokens.brand,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: AppTokens.line,
      labelStyle: _sans(15, 20, FontWeight.w600),
      unselectedLabelStyle: _sans(15, 20, FontWeight.w500),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? AppTokens.brand
              : AppTokens.surface,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? AppTokens.onBrand
              : AppTokens.ink,
        ),
        side: const WidgetStatePropertyAll(BorderSide(color: AppTokens.line)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppTokens.surface,
      hintStyle: const TextStyle(color: AppTokens.inkMuted),
      border: field(AppTokens.line),
      enabledBorder: field(AppTokens.line),
      focusedBorder: field(AppTokens.brandDeep, 2),
      errorBorder: field(AppTokens.danger),
      focusedErrorBorder: field(AppTokens.danger, 2),
      errorStyle: const TextStyle(color: AppTokens.danger),
    ),
    searchBarTheme: SearchBarThemeData(
      backgroundColor: const WidgetStatePropertyAll(AppTokens.surface),
      surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
      shadowColor: const WidgetStatePropertyAll(softShadow),
      elevation: const WidgetStatePropertyAll(3),
      shape: const WidgetStatePropertyAll(pill),
      constraints: const BoxConstraints(minHeight: 54),
      hintStyle: WidgetStatePropertyAll(
        _sans(14, 22, FontWeight.w400).copyWith(color: AppTokens.inkMuted),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppTokens.tangerine,
      foregroundColor: AppTokens.onBrand,
      elevation: 6,
      shape: CircleBorder(),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppTokens.ink,
      contentTextStyle: _sans(
        14,
        22,
        FontWeight.w500,
      ).copyWith(color: AppTokens.bg),
      actionTextColor: AppTokens.amber,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: AppTokens.brand,
      linearTrackColor: AppTokens.surfaceTint,
      circularTrackColor: AppTokens.surfaceTint,
      borderRadius: BorderRadius.circular(AppTokens.radiusPill),
    ),
    dividerTheme: const DividerThemeData(color: AppTokens.line),
  );
}
