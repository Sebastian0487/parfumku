import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';
import '../domain/bottle_shape.dart';

const kWaveAmplitude = 5.0;

class BottlePainter extends CustomPainter {
  BottlePainter({
    required this.shape,
    required this.fraction,
    required this.color,
    required this.wavePhase,
  });

  final BottleShape shape;
  final double fraction;
  final Color color;
  final double wavePhase;

  @override
  void paint(Canvas canvas, Size size) {
    final paths = bottlePaths(shape, size);
    final bounds = paths.body.getBounds();
    final stroke = Paint()
      ..color = AppTokens.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppTokens.strokeBottle
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(paths.body, Paint()..color = AppTokens.card);

    final top = liquidTop(bounds, fraction);
    final room = min(top - bounds.top, bounds.bottom - top);
    final amplitude = min(kWaveAmplitude, max(0.0, room));
    if (fraction > 0) {
      final liquid = Path()..moveTo(bounds.left, bounds.bottom);
      const steps = 24;
      for (var i = 0; i <= steps; i++) {
        final x = bounds.left + bounds.width * i / steps;
        final y = top + sin(wavePhase + i / steps * 2 * pi) * amplitude;
        liquid.lineTo(x, y);
      }
      liquid
        ..lineTo(bounds.right, bounds.bottom)
        ..close();
      canvas
        ..save()
        ..clipPath(paths.body)
        ..drawPath(liquid, Paint()..color = color)
        ..restore();
    }

    final gloss = Paint()
      ..color = Colors.white.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    canvas
      ..save()
      ..clipPath(paths.body)
      ..drawLine(
        Offset(
          bounds.left + bounds.width * 0.16,
          bounds.top + bounds.height * 0.14,
        ),
        Offset(
          bounds.left + bounds.width * 0.16,
          bounds.top + bounds.height * 0.42,
        ),
        gloss,
      )
      ..restore();

    canvas
      ..drawPath(paths.body, stroke)
      ..drawPath(paths.neck, Paint()..color = AppTokens.card)
      ..drawPath(paths.neck, stroke)
      ..drawPath(paths.cap, Paint()..color = AppTokens.ink);
  }

  @override
  bool shouldRepaint(BottlePainter old) =>
      old.shape != shape ||
      old.fraction != fraction ||
      old.color != color ||
      old.wavePhase != wavePhase;
}
