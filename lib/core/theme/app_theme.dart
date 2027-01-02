import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;

import 'app_colors.dart';
import 'app_tokens.dart';

TextStyle _sans(
  Color color,
  double size,
  double lineHeight,
  FontWeight weight,
) => TextStyle(
  fontFamily: AppTokens.fontFamily,
  color: color,
  fontSize: size,
  height: lineHeight / size,
  fontWeight: weight,
);

TextStyle _display(
  Color color,
  double size,
  double lineHeight,
  double tracking,
) => TextStyle(
  fontFamily: AppTokens.fontFamily,
  color: color,
  fontSize: size,
  height: lineHeight / size,
  fontWeight: FontWeight.w700,
  letterSpacing: tracking,
);

ThemeData buildAppTheme([Brightness brightness = Brightness.light]) {
  final dark = brightness == Brightness.dark;
  final c = dark ? AppColors.dark : AppColors.light;
  final scheme =
      ColorScheme.fromSeed(
        seedColor: AppTokens.brand,
        brightness: brightness,
        surface: c.bg,
      ).copyWith(
        primary: AppTokens.brand,
        onPrimary: AppTokens.onBrand,
        primaryContainer: c.surfaceTint,
        onPrimaryContainer: c.brandText,
        secondary: AppTokens.leaf,
        onSecondary: AppTokens.onBrand,
        secondaryContainer: c.surfaceTint,
        onSecondaryContainer: c.brandText,
        tertiary: AppTokens.tangerine,
        onTertiary: AppTokens.onBrand,
        error: c.dangerText,
        onError: AppTokens.onBrand,
        surface: c.bg,
        onSurface: c.ink,
        onSurfaceVariant: c.inkMuted,
        surfaceContainerLowest: c.surface,
        surfaceContainerLow: c.surface,
        surfaceContainer: c.surfaceTint,
        surfaceContainerHigh: c.surfaceTint,
        surfaceContainerHighest: c.surfaceTint,
        outline: c.inkFaint,
        outlineVariant: c.line,
      );

  final base = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    fontFamily: AppTokens.fontFamily,
    scaffoldBackgroundColor: c.bg,
  );

  final text = base.textTheme.apply(
    fontFamily: AppTokens.fontFamily,
    bodyColor: c.ink,
    displayColor: c.ink,
  );

  const pill = StadiumBorder();
  final cardShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AppTokens.radiusLg),
  );

  final fieldShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AppTokens.radiusField),
  );

  OutlineInputBorder field(Color color, [double width = 1.5]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusField),
        borderSide: BorderSide(color: color, width: width),
      );

  return base.copyWith(
    extensions: [c],
    textTheme: text.copyWith(
      displayLarge: _display(c.ink, 34, 40, -0.68),
      displayMedium: _display(c.ink, 34, 40, -0.68),
      displaySmall: _display(c.ink, 30, 36, -0.6),
      headlineLarge: _display(c.ink, 24, 30, -0.24),
      headlineMedium: _display(c.ink, 24, 30, -0.24),
      headlineSmall: _display(c.ink, 24, 30, -0.24),
      titleLarge: _sans(c.ink, 20, 28, FontWeight.w600),
      titleMedium: _sans(c.ink, 17, 24, FontWeight.w600),
      titleSmall: _sans(c.ink, 15, 22, FontWeight.w600),
      // Gaya teks kolom input: Safari iOS men-zoom halaman bila < 16px.
      bodyLarge: _sans(c.ink, 16, 24, FontWeight.w400),
      bodyMedium: _sans(c.ink, 14, 22, FontWeight.w400),
      bodySmall: _sans(c.ink, 12, 18, FontWeight.w400),
      labelLarge: _sans(c.ink, 15, 20, FontWeight.w600),
      labelMedium: _sans(c.ink, 13, 18, FontWeight.w500),
      labelSmall: _sans(c.ink, 11, 16, FontWeight.w500),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: c.bg,
      foregroundColor: c.ink,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      centerTitle: false,
      titleTextStyle: _display(c.ink, 24, 30, -0.24).copyWith(color: c.ink),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: c.surface,
      surfaceTintColor: Colors.transparent,
      shape: cardShape.copyWith(side: BorderSide(color: c.line)),
      margin: EdgeInsets.zero,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusXl),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: c.surface,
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
        disabledBackgroundColor: c.surfaceTint,
        disabledForegroundColor: c.inkFaint,
        elevation: 0,
        minimumSize: const Size(48, AppTokens.sizeButton),
        padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingLg),
        shape: pill,
        textStyle: _sans(c.ink, 15, 20, FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: c.brandText,
        minimumSize: const Size(48, AppTokens.sizeButton),
        padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingLg),
        side: const BorderSide(color: AppTokens.brand, width: 1.5),
        shape: pill,
        textStyle: _sans(c.ink, 15, 20, FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: c.brandText,
        shape: pill,
        textStyle: _sans(c.ink, 15, 20, FontWeight.w600),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: c.ink),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: c.surface,
      selectedColor: AppTokens.brand,
      secondarySelectedColor: AppTokens.brand,
      disabledColor: c.surfaceTint,
      elevation: 0,
      pressElevation: 0,
      side: BorderSide(color: c.line),
      labelStyle: _sans(c.ink, 13, 18, FontWeight.w500).copyWith(
        color: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppTokens.onBrand : c.ink,
        ),
      ),
      secondaryLabelStyle: _sans(
        c.ink,
        13,
        18,
        FontWeight.w500,
      ).copyWith(color: AppTokens.onBrand),
      iconTheme: IconThemeData(
        size: 18,
        color: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppTokens.onBrand : c.ink,
        ),
      ),
      checkmarkColor: AppTokens.onBrand,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      shape: fieldShape,
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: c.brandText,
      unselectedLabelColor: c.inkMuted,
      indicatorColor: AppTokens.brand,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: c.line,
      labelStyle: _sans(c.ink, 15, 20, FontWeight.w600),
      unselectedLabelStyle: _sans(c.ink, 15, 20, FontWeight.w500),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppTokens.brand : c.surface,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppTokens.onBrand : c.ink,
        ),
        side: WidgetStatePropertyAll(BorderSide(color: c.line)),
        shape: WidgetStatePropertyAll(fieldShape),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.surface,
      hintStyle: TextStyle(color: c.inkMuted),
      border: field(c.line),
      enabledBorder: field(c.line),
      focusedBorder: field(c.brandText, 2),
      errorBorder: field(c.dangerText),
      focusedErrorBorder: field(c.dangerText, 2),
      errorStyle: TextStyle(color: c.dangerText),
    ),
    searchBarTheme: SearchBarThemeData(
      backgroundColor: WidgetStatePropertyAll(c.surface),
      surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
      elevation: const WidgetStatePropertyAll(0),
      side: WidgetStatePropertyAll(BorderSide(color: c.line)),
      shape: WidgetStatePropertyAll(fieldShape),
      constraints: const BoxConstraints(minHeight: 54),
      hintStyle: WidgetStatePropertyAll(
        _sans(c.ink, 14, 22, FontWeight.w400).copyWith(color: c.inkMuted),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppTokens.tangerine,
      foregroundColor: AppTokens.onBrand,
      elevation: 0,
      shape: CircleBorder(),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: c.ink,
      contentTextStyle: _sans(
        c.ink,
        14,
        22,
        FontWeight.w500,
      ).copyWith(color: c.bg),
      actionTextColor: dark ? AppTokens.brandDeep : AppTokens.amber,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: AppTokens.brand,
      linearTrackColor: c.surfaceTint,
      circularTrackColor: c.surfaceTint,
      borderRadius: BorderRadius.circular(AppTokens.radiusPill),
    ),
    dividerTheme: DividerThemeData(color: c.line),
  );
}
