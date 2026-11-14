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
    final k = size.height / AppTokens.heroBottleHeight;
    final paths = bottlePaths(shape, size);
    final outer = paths.body;
    final ob = outer.getBounds();
    final glass = 0.045 * size.width;
    final ib = Rect.fromLTRB(
      ob.left + glass,
      ob.top + glass * 0.7,
      ob.right - glass,
      ob.bottom - glass * 2.2,
    );
    final toInner = Matrix4.identity()
      ..translateByDouble(ib.left, ib.top, 0, 1)
      ..scaleByDouble(ib.width / ob.width, ib.height / ob.height, 1, 1)
      ..translateByDouble(-ob.left, -ob.top, 0, 1);
    final inner = outer.transform(toInner.storage);
    final floorY = kFloorY * size.height;

    _paintReflection(canvas, size, outer, floorY, k);
    _paintFloor(canvas, size, floorY, k);

    canvas
      ..drawPath(outer, Paint()..color = AppTokens.paper2)
      ..drawPath(inner, Paint()..color = AppTokens.card);

    _paintLiquid(canvas, inner, k);

    canvas
      ..save()
      ..clipPath(inner)
      ..drawLine(
        Offset(ib.left + ib.width * 0.13, ib.top + ib.height * 0.12),
        Offset(ib.left + ib.width * 0.13, ib.top + ib.height * 0.48),
        Paint()
          ..color = Colors.white.withValues(alpha: 0.7)
          ..strokeWidth = 4 * k
          ..strokeCap = StrokeCap.round,
      )
      ..restore();

    final thin = Paint()
      ..color = AppTokens.ink.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1 * k
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(inner, thin);

    if (paths.facets.isNotEmpty) {
      final s = toInner.storage;
      for (final o in paths.facets) {
        canvas.drawLine(
          o,
          Offset(s[0] * o.dx + s[12], s[5] * o.dy + s[13]),
          thin,
        );
      }
    }

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(ib.center.dx, ib.bottom - glass * 0.2),
        width: ib.width * 0.82,
        height: glass * 1.1,
      ),
      thin,
    );

    canvas.drawPath(
      outer,
      Paint()
        ..color = AppTokens.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppTokens.strokeBottle * k
        ..strokeJoin = StrokeJoin.round,
    );

    _paintAtomizer(canvas, size, paths, k);
  }

  void _paintLiquid(Canvas canvas, Path inner, double k) {
    if (fraction <= 0) return;
    final b = inner.getBounds();
    final top = liquidTop(b, fraction);
    final room = min(top - b.top, b.bottom - top);
    final amplitude = min(kWaveAmplitude * k, max(0.0, room));
    final surface = Path();
    const steps = 32;
    for (var i = 0; i <= steps; i++) {
      final x = b.left + b.width * i / steps;
      final y = top + sin(wavePhase + i / steps * 2 * pi) * amplitude;
      if (i == 0) {
        surface.moveTo(x, y);
      } else {
        surface.lineTo(x, y);
      }
    }
    final liquid = Path.from(surface)
      ..lineTo(b.right, b.bottom)
      ..lineTo(b.left, b.bottom)
      ..close();
    final body = Rect.fromLTRB(b.left, top - amplitude, b.right, b.bottom);
    canvas
      ..save()
      ..clipPath(inner)
      ..drawPath(
        liquid,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.lerp(color, Colors.white, 0.25)!,
              color,
              Color.lerp(color, AppTokens.ink, 0.12)!,
            ],
            stops: const [0, 0.35, 1],
          ).createShader(body),
      )
      ..drawPath(
        surface,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6 * k,
      )
      ..restore();
  }

  void _paintFloor(Canvas canvas, Size size, double floorY, double k) {
    final shader = LinearGradient(
      colors: [
        AppTokens.ink.withValues(alpha: 0),
        AppTokens.ink.withValues(alpha: 0.35),
        AppTokens.ink.withValues(alpha: 0.35),
        AppTokens.ink.withValues(alpha: 0),
      ],
      stops: const [0, 0.2, 0.8, 1],
    ).createShader(Rect.fromLTWH(0, floorY, size.width, 1));
    canvas.drawLine(
      Offset(0, floorY),
      Offset(size.width, floorY),
      Paint()
        ..shader = shader
        ..strokeWidth = 1 * k,
    );
  }

  void _paintReflection(
    Canvas canvas,
    Size size,
    Path outer,
    double floorY,
    double k,
  ) {
    final flip = Matrix4.identity()
      ..translateByDouble(0, 2 * floorY, 0, 1)
      ..scaleByDouble(1, -1, 1, 1);
    final mirrored = outer.transform(flip.storage);
    final area = Rect.fromLTRB(0, floorY, size.width, size.height);
    final fade = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        AppTokens.ink.withValues(alpha: 0.16),
        AppTokens.ink.withValues(alpha: 0),
      ],
    ).createShader(area);
    canvas
      ..save()
      ..clipRect(area)
      ..drawPath(
        mirrored,
        Paint()
          ..shader = fade
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4 * k,
      )
      ..restore();
  }

  void _paintAtomizer(Canvas canvas, Size size, BottlePaths p, double k) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final fill = Paint()..color = AppTokens.paper;
    final line = Paint()
      ..color = AppTokens.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6 * k
      ..strokeJoin = StrokeJoin.round;

    void piece(Path path) => canvas
      ..drawPath(path, fill)
      ..drawPath(path, line);

    RRect box(double half, double bottom, double height, double r) =>
        RRect.fromLTRBR(
          cx - half * w,
          (bottom - height) * h,
          cx + half * w,
          bottom * h,
          Radius.circular(r * w),
        );

    final base = p.collarY;
    final plateTop = base - 0.028;
    piece(
      Path()
        ..moveTo(cx - (p.collarHalf + 0.035) * w, base * h)
        ..lineTo(cx + (p.collarHalf + 0.035) * w, base * h)
        ..lineTo(cx + (p.collarHalf - 0.02) * w, plateTop * h)
        ..lineTo(cx - (p.collarHalf - 0.02) * w, plateTop * h)
        ..close(),
    );

    final ferruleHalf = max(0.085, p.collarHalf - 0.045);
    final ferrule = box(ferruleHalf, plateTop, 0.05, 0.012);
    piece(Path()..addRRect(ferrule));
    final band = ferrule.top + ferrule.height * 0.32;
    canvas.drawLine(
      Offset(ferrule.left, band),
      Offset(ferrule.right, band),
      line,
    );

    final ringTop = plateTop - 0.05;
    final ring = box(ferruleHalf - 0.02, ringTop, 0.018, 0.006);
    piece(Path()..addRRect(ring));

    final actuatorBottom = ringTop - 0.018;
    final actuator = RRect.fromLTRBAndCorners(
      cx - 0.075 * w,
      (actuatorBottom - 0.075) * h,
      cx + 0.075 * w,
      actuatorBottom * h,
      topLeft: Radius.circular(0.03 * w),
      topRight: Radius.circular(0.03 * w),
      bottomLeft: Radius.circular(0.008 * w),
      bottomRight: Radius.circular(0.008 * w),
    );
    piece(Path()..addRRect(actuator));
    final nozzle = Offset(cx, actuator.top + actuator.height * 0.38);
    canvas
      ..drawCircle(nozzle, 0.022 * w, line)
      ..drawCircle(nozzle, 1.6 * k, Paint()..color = AppTokens.gold);
  }

  @override
  bool shouldRepaint(BottlePainter old) =>
      old.shape != shape ||
      old.fraction != fraction ||
      old.color != color ||
      old.wavePhase != wavePhase;
}
