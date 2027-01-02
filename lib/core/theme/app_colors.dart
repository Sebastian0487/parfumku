import 'package:flutter/material.dart';

import 'app_tokens.dart';

/// Warna netral yang berbeda antara mode terang dan gelap. Nilai [light] sama
/// persis dengan konstanta netral di [AppTokens]; warna merek (biru, jingga)
/// dan warna data (cairan botol) tetap konstanta.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.bg,
    required this.surface,
    required this.surfaceTint,
    required this.ink,
    required this.inkMuted,
    required this.inkFaint,
    required this.line,
    required this.brandText,
    required this.leafText,
    required this.success,
    required this.dangerText,
  });

  final Color bg;
  final Color surface;
  final Color surfaceTint;
  final Color ink;
  final Color inkMuted;
  final Color inkFaint;
  final Color line;

  /// Biru untuk teks, ikon, dan garis fokus di atas [surface]/[surfaceTint].
  final Color brandText;

  /// Biru langit untuk teks/ikon tombol kaca.
  final Color leafText;
  final Color success;

  /// Jingga tua untuk teks dan garis galat.
  final Color dangerText;

  static const light = AppColors(
    bg: AppTokens.bg,
    surface: AppTokens.surface,
    surfaceTint: AppTokens.surfaceTint,
    ink: AppTokens.ink,
    inkMuted: AppTokens.inkMuted,
    inkFaint: AppTokens.inkFaint,
    line: AppTokens.line,
    brandText: AppTokens.brandDeep,
    leafText: AppTokens.leafDeep,
    success: AppTokens.success,
    dangerText: AppTokens.danger,
  );

  static const dark = AppColors(
    bg: Color(0xFF0B1320),
    surface: Color(0xFF131E30),
    surfaceTint: Color(0xFF1B2A42),
    ink: Color(0xFFE8EEF8),
    inkMuted: Color(0xFF9DB0CB),
    inkFaint: Color(0xFF8094B0),
    line: Color(0xFF26364F),
    brandText: Color(0xFF8DB4F7),
    leafText: Color(0xFF7FC0F2),
    success: Color(0xFF4CC9A0),
    dangerText: Color(0xFFFF8A5C),
  );

  @override
  AppColors copyWith({
    Color? bg,
    Color? surface,
    Color? surfaceTint,
    Color? ink,
    Color? inkMuted,
    Color? inkFaint,
    Color? line,
    Color? brandText,
    Color? leafText,
    Color? success,
    Color? dangerText,
  }) => AppColors(
    bg: bg ?? this.bg,
    surface: surface ?? this.surface,
    surfaceTint: surfaceTint ?? this.surfaceTint,
    ink: ink ?? this.ink,
    inkMuted: inkMuted ?? this.inkMuted,
    inkFaint: inkFaint ?? this.inkFaint,
    line: line ?? this.line,
    brandText: brandText ?? this.brandText,
    leafText: leafText ?? this.leafText,
    success: success ?? this.success,
    dangerText: dangerText ?? this.dangerText,
  );

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      bg: mix(bg, other.bg),
      surface: mix(surface, other.surface),
      surfaceTint: mix(surfaceTint, other.surfaceTint),
      ink: mix(ink, other.ink),
      inkMuted: mix(inkMuted, other.inkMuted),
      inkFaint: mix(inkFaint, other.inkFaint),
      line: mix(line, other.line),
      brandText: mix(brandText, other.brandText),
      leafText: mix(leafText, other.leafText),
      success: mix(success, other.success),
      dangerText: mix(dangerText, other.dangerText),
    );
  }
}

extension AppColorsContext on BuildContext {
  /// Palet netral tema aktif; terang bila tema tidak memasang [AppColors].
  AppColors get colors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.light;
}
