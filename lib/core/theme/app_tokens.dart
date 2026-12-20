import 'package:flutter/material.dart';

/// Token tema. Palet biru (revisi 2026-12-18) di atas struktur Lagoon Glow.
/// shortcut: nama lama dipertahankan agar pemakai tak berubah; `leaf` kini biru
/// langit dan `berry` indigo. Ganti nama bila palet berubah lagi.
abstract final class AppTokens {
  static const Color bg = Color(0xFFF3F7FD);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceTint = Color(0xFFE2ECFA);
  static const Color ink = Color(0xFF0F1E33);
  static const Color inkMuted = Color(0xFF55657D);
  static const Color inkFaint = Color(0xFF8190A8);
  static const Color line = Color(0xFFDCE6F3);

  static const Color brand = Color(0xFF1F5FD6);
  static const Color brandDeep = Color(0xFF173F9E);
  static const Color brandLight = Color(0xFF5B93F0);
  static const Color onBrand = Color(0xFFFFFFFF);
  static const Color leaf = Color(0xFF1E88D8);
  static const Color leafDeep = Color(0xFF0E5FA8);
  static const Color tangerine = Color(0xFFF26B21);
  static const Color tangerineDeep = Color(0xFFB8420A);
  static const Color berry = Color(0xFF5B5BD6);
  static const Color berryDeep = Color(0xFF3F3FA8);
  static const Color amber = Color(0xFFFFB075);
  static const Color gold = Color(0xFFF2C879);

  /// Garis tepi tutup botol di atas panggung terang (gold terlalu pucat di sana).
  static const Color goldDeep = Color(0xFFB7862F);

  static const Color success = Color(0xFF1F7F5C);
  static const Color warning = Color(0xFFB8420A);
  static const Color danger = tangerineDeep;

  static const Color glassFill = Color(0x38FFFFFF);
  static const Color glassEdge = Color(0xCCFFFFFF);

  // Warna cairan adalah data (keluarga aroma), bukan bagian tema.
  static const Color familySegar = Color(0xFF4FA3A5);
  static const Color familyManis = Color(0xFFE0A458);
  static const Color familyBunga = Color(0xFFD97A9C);
  static const Color familyKayu = Color(0xFF8A6A4F);
  static const Color familyHangat = Color(0xFFC2573A);
  static const Color familyLainnya = Color(0xFFB8AFA6);

  static const List<Color> recapBackgrounds = [
    ink,
    brandDeep,
    leafDeep,
    tangerineDeep,
    berryDeep,
    brand,
  ];

  static const LinearGradient gBrand = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brandLight, brandDeep],
  );

  /// Biru yang cukup gelap di seluruh bidang, untuk teks putih (>= 5,7:1).
  static const LinearGradient gBrandDeep = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brand, brandDeep],
  );
  static const LinearGradient gLeaf = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [leaf, leafDeep],
  );
  static const LinearGradient gTangerine = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF78545), Color(0xFFC24A0C)],
  );
  static const LinearGradient gBerry = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [berry, berryDeep],
  );

  /// Satu-satunya bayangan token: lencana persen di botol. Bayangan lain hanya
  /// di sekitar botol (panggung dan lantai), tidak di kartu, tombol, atau nav.
  static const List<BoxShadow> shadowBottle = [
    BoxShadow(color: Color(0x2E2B1A12), offset: Offset(0, 6), blurRadius: 14),
  ];

  static const String fontFamily = 'Onest';

  static const double gutter = 18;
  static const double spacingXs = 4;
  static const double spacingSm = 8;
  static const double spacing12 = 12;
  static const double spacingMd = 16;
  static const double spacing20 = 20;
  static const double spacingLg = 24;
  static const double spacingXl = 32;

  static const double radiusXs = 8;
  static const double radiusSm = 12;
  static const double radiusMd = 16;
  static const double radiusLg = 22;
  static const double radiusXl = 28;
  static const double radiusPill = 999;

  /// Sudut kolom isian, chip, tombol segmen, dan kolom cari: lembut tapi
  /// tidak sampai pil.
  static const double radiusField = 12;

  static const double strokeBottle = 2.2;

  static const double sizeTouch = 44;
  static const double sizeButton = 52;
  static const double sizeNav = 66;
  static const double sprayButtonSize = 140;
  static const double sprayFabSize = 72;
  static const double heroBottleHeight = 420;

  static const Duration durMicro = Duration(milliseconds: 120);
  static const Duration durLiquid = Duration(milliseconds: 700);
  static const Duration durWave = Duration(milliseconds: 2600);
  static const Duration durNav = Duration(milliseconds: 220);
}
