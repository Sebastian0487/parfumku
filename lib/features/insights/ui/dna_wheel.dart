import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';
import '../domain/scent_dna.dart';

Color familyColor(ScentFamily? family) => switch (family) {
  ScentFamily.segar => AppTokens.familySegar,
  ScentFamily.manis => AppTokens.familyManis,
  ScentFamily.bunga => AppTokens.familyBunga,
  ScentFamily.kayu => AppTokens.familyKayu,
  ScentFamily.hangat => AppTokens.familyHangat,
  null => AppTokens.familyLainnya,
};

List<Color> sliceColors(List<DnaSlice> slices) {
  final seen = <ScentFamily?, int>{};
  return [
    for (final s in slices)
      Color.lerp(
        familyColor(s.family),
        Colors.white,
        0.22 * (seen.update(s.family, (v) => v + 1, ifAbsent: () => 0)),
      )!,
  ];
}

class DnaWheel extends StatelessWidget {
  const DnaWheel({super.key, required this.slices, this.size = 180});

  final List<DnaSlice> slices;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _DnaWheelPainter(slices, sliceColors(slices)),
      ),
    );
  }
}

class _DnaWheelPainter extends CustomPainter {
  _DnaWheelPainter(this.slices, this.colors);

  final List<DnaSlice> slices;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.18;
    final rect = Rect.fromLTWH(
      stroke / 2,
      stroke / 2,
      size.width - stroke,
      size.height - stroke,
    );
    final total = slices.fold<double>(0, (s, x) => s + x.share);
    if (total <= 0) return;
    const gap = 0.02;
    var start = -pi / 2;
    for (var i = 0; i < slices.length; i++) {
      final sweep = 2 * pi * slices[i].share / total;
      canvas.drawArc(
        rect,
        start + gap / 2,
        max(0, sweep - gap),
        false,
        Paint()
          ..color = colors[i]
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..strokeCap = StrokeCap.butt,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_DnaWheelPainter old) => old.slices != slices;
}
