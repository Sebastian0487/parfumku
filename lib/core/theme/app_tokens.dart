import 'package:flutter/material.dart';

/// Token Lagoon Glow (LGDS). Sumber: docs/design/lagoon-glow/tokens.json.
abstract final class AppTokens {
  static const Color bg = Color(0xFFFFF6EC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceTint = Color(0xFFFFE9D6);
  static const Color ink = Color(0xFF2B1A12);
  static const Color inkMuted = Color(0xFF7A6252);
  static const Color inkFaint = Color(0xFFA38C7B);
  static const Color line = Color(0xFFF4E0CE);

  static const Color brand = Color(0xFF0B8074);
  static const Color brandDeep = Color(0xFF07635B);
  static const Color brandLight = Color(0xFF1FB09E);
  static const Color onBrand = Color(0xFFFFFFFF);
  static const Color leaf = Color(0xFF3FA34D);
  static const Color leafDeep = Color(0xFF1F7A33);
  static const Color tangerine = Color(0xFFF26B21);
  static const Color tangerineDeep = Color(0xFFB8420A);
  static const Color berry = Color(0xFFF0568F);
  static const Color berryDeep = Color(0xFFC72E73);
  static const Color pink = Color(0xFFFFA1C6);
  static const Color amber = Color(0xFFFFB075);
  static const Color amberDeep = Color(0xFFFF9448);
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

  /// Teal yang cukup gelap di seluruh bidang, untuk teks putih (>= 4,8:1).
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
  static const LinearGradient gStage = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFC9A3), Color(0xFFFF8FB8), Color(0xFF0A7468)],
    stops: [0, 0.45, 1],
  );
  static const LinearGradient gFloor = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x000A7468), Color(0xFF055750)],
  );

  static const List<BoxShadow> shadowSoft = [
    BoxShadow(color: Color(0x220B8074), offset: Offset(0, 6), blurRadius: 14),
  ];
  static const List<BoxShadow> shadowNav = [
    BoxShadow(color: Color(0x3A0B8074), offset: Offset(0, 10), blurRadius: 24),
  ];
  static const List<BoxShadow> glowBrand = [
    BoxShadow(color: Color(0x660B8074), offset: Offset(0, 12), blurRadius: 20),
  ];
  static const List<BoxShadow> glowLeaf = [
    BoxShadow(color: Color(0x662E9142), offset: Offset(0, 14), blurRadius: 22),
  ];
  static const List<BoxShadow> glowTangerine = [
    BoxShadow(color: Color(0x66F26B21), offset: Offset(0, 12), blurRadius: 18),
  ];
  static const List<BoxShadow> glowBerry = [
    BoxShadow(color: Color(0x66F0568F), offset: Offset(0, 12), blurRadius: 18),
  ];
  static const List<BoxShadow> glowFab = [
    BoxShadow(color: Color(0x99F26B21), offset: Offset(0, 10), blurRadius: 20),
  ];
  static const List<BoxShadow> glowStage = [
    BoxShadow(color: Color(0x660B8074), offset: Offset(0, 16), blurRadius: 26),
  ];
  static const List<BoxShadow> shadowGlassButton = [
    BoxShadow(color: Color(0x550F4A22), offset: Offset(0, 6), blurRadius: 14),
  ];

  static const String fontFamily = 'Onest';
  static const String displayFamily = 'Syne';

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
