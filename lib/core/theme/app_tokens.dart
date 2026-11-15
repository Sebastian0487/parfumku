import 'package:flutter/material.dart';

abstract final class AppTokens {
  static const Color paper = Color(0xFFFBF5EC);
  static const Color paper2 = Color(0xFFF4EADB);
  static const Color card = Color(0xFFFFFCF7);
  static const Color ink = Color(0xFF2B1D2A);
  static const Color inkMuted = Color(0xFF6B5C68);
  static const Color rule = Color(0xFFEBDDCB);
  static const Color edge = Color(0xFFDCC7AC);

  static const Color pear = Color(0xFFF5B53F);
  static const Color pearDeep = Color(0xFFC98914);
  static const Color blue = Color(0xFFA83466);
  static const Color coral = Color(0xFFEE5A47);
  static const Color mint = Color(0xFF8FD9BD);
  static const Color mintDeep = Color(0xFF1F7F5C);
  static const Color gold = Color(0xFFB7862F);

  static const Color seed = pear;
  static const Color surfaceWarm = paper;
  static const Color warning = coral;
  static const Color success = mintDeep;

  static const Color familySegar = Color(0xFF4FA3A5);
  static const Color familyManis = Color(0xFFE0A458);
  static const Color familyBunga = Color(0xFFD97A9C);
  static const Color familyKayu = Color(0xFF8A6A4F);
  static const Color familyHangat = Color(0xFFC2573A);
  static const Color familyLainnya = Color(0xFFB8AFA6);

  static const List<Color> recapBackgrounds = [
    Color(0xFF2B1D2A),
    Color(0xFFA83466),
    Color(0xFF8A6A4F),
    Color(0xFFC2573A),
    Color(0xFF1F7F5C),
    Color(0xFF5D3B6E),
  ];

  static const String fontFamily = 'Outfit';

  static const double spacingXs = 4;
  static const double spacingSm = 8;
  static const double spacingMd = 16;
  static const double spacingLg = 24;
  static const double spacingXl = 32;

  static const double radiusSm = 8;
  static const double radiusMd = 16;
  static const double radiusLg = 24;
  static const double radiusStock = 16;

  static const double pressEdge = 5;
  static const double pressEdgeDown = 1;
  static const double strokeBottle = 2.2;

  static const double sprayButtonSize = 140;
  static const double sprayFabSize = 68;
  static const double heroBottleHeight = 420;

  static const Duration durMicro = Duration(milliseconds: 120);
  static const Duration durLiquid = Duration(milliseconds: 700);
  static const Duration durWave = Duration(milliseconds: 2600);
  static const Duration durNav = Duration(milliseconds: 220);
}
