import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';
import '../domain/bottle_shape.dart';

enum _Metal { gold, silver, dark, clear }

const _goldHi = Color(0xFFFFECBE);
const _silverStops = [Color(0xFFFAFAFC), Color(0xFFC4CBD5), Color(0xFF78828F)];
const _silverEdge = Color(0xFF5A626E);
const _darkStops = [Color(0xFF5A606E), Color(0xFF282E3C), Color(0xFF0F1624)];

/// Draws the shape-specific details on top of the glass: label plate, extra
/// lines. Plain geometry only; no text and no logos.
void paintBottleDetails(Canvas canvas, Size size, BottlePaths p, double k) {
  final w = size.width;
  final h = size.height;
  final label = p.label;
  if (label != null) {
    final paper = p.labelStyle == LabelStyle.paper;
    final edge = paper ? AppTokens.ink : AppTokens.goldDeep;
    final r = Rect.fromLTRB(
      label.left * w,
      label.top * h,
      label.right * w,
      label.bottom * h,
    );
    canvas
      ..drawRect(
        r,
        Paint()..color = Colors.white.withValues(alpha: paper ? 0.92 : 0.22),
      )
      ..drawRect(
        r,
        Paint()
          ..color = edge
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5 * k,
      )
      ..drawRect(
        r.deflate(0.012 * w),
        Paint()
          ..color = edge
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1 * k,
      );
  }
  for (final l in p.lines) {
    canvas.drawLine(
      Offset(l[0] * w, l[1] * h),
      Offset(l[2] * w, l[3] * h),
      Paint()
        ..color = AppTokens.ink.withValues(alpha: 0.55)
        ..strokeWidth = 1.2 * k,
    );
  }
}

/// Caps for the shapes that need more than the generic atomizer, drawn in
/// unit coordinates (x across the width, y down the height).
void paintStyledCap(Canvas canvas, Size size, BottlePaths p, double k) {
  final c = _CapPen(canvas, size, k);
  switch (p.cap) {
    case CapStyle.silverTall:
      c
        ..rr(0.125, 0.374, 0.030, 0.006, _Metal.silver)
        ..path(
          (u) => u
            ..moveTo(0.40, 0.348)
            ..lineTo(0.35, 0.19)
            ..cubicTo(0.345, 0.13, 0.43, 0.115, 0.5, 0.115)
            ..cubicTo(0.57, 0.115, 0.655, 0.13, 0.65, 0.19)
            ..lineTo(0.60, 0.348)
            ..close(),
          _Metal.silver,
        )
        ..line(0.43, 0.16, 0.415, 0.32, Colors.white.withValues(alpha: 0.8), 2);
    case CapStyle.octagon:
      c
        ..rr(0.085, 0.375, 0.020, 0.004, _Metal.clear)
        ..poly(const [
          Offset(0.385, 0.356),
          Offset(0.335, 0.185),
          Offset(0.360, 0.145),
          Offset(0.640, 0.145),
          Offset(0.665, 0.185),
          Offset(0.615, 0.356),
        ], _Metal.clear)
        ..line(0.44, 0.185, 0.44, 0.356, AppTokens.ink)
        ..line(0.56, 0.185, 0.56, 0.356, AppTokens.ink)
        ..line(0.335, 0.185, 0.665, 0.185, AppTokens.ink)
        ..line(0.36, 0.145, 0.335, 0.185, AppTokens.ink)
        ..line(0.64, 0.145, 0.665, 0.185, AppTokens.ink);
    case CapStyle.goldDisc:
      c
        ..rr(0.115, 0.225, 0.085, 0.045, _Metal.gold)
        ..rr(0.09, 0.262, 0.030, 0.01, _Metal.gold)
        ..rr(0.085, 0.298, 0.016, 0.006, _Metal.gold)
        ..line(0.41, 0.247, 0.59, 0.247, AppTokens.goldDeep);
    case CapStyle.bar:
      c
        ..rr(0.10, 0.262, 0.022, 0.004, _Metal.gold)
        ..rr(0.075, 0.240, 0.045, 0.012, _Metal.dark)
        ..ring(0.5, 0.2175, 0.014, AppTokens.goldDeep);
    case CapStyle.ribbed:
      c
        ..rr(0.15, 0.333, 0.016, 0.004, _Metal.gold)
        ..rr(0.21, 0.318, 0.175, 0.012, _Metal.gold);
      for (var i = 0; i <= 12; i++) {
        final x = 0.32 + i * 0.03;
        c.line(x, 0.158, x, 0.30, AppTokens.goldDeep);
      }
    case CapStyle.wideGold:
      c
        ..rr(0.20, 0.328, 0.105, 0.008, _Metal.gold)
        ..line(0.30, 0.255, 0.70, 0.255, AppTokens.goldDeep, 1.2)
        ..line(0.30, 0.30, 0.70, 0.30, AppTokens.goldDeep, 1.2)
        ..rr(0.12, 0.338, 0.012, 0.003, _Metal.gold);
    case CapStyle.drum:
      c
        ..rr(0.14, 0.325, 0.020, 0.004, _Metal.gold)
        ..rr(0.20, 0.307, 0.125, 0.02, _Metal.dark)
        ..line(0.30, 0.19, 0.70, 0.19, AppTokens.goldDeep, 2)
        ..line(0.30, 0.285, 0.70, 0.285, AppTokens.goldDeep, 2);
    case CapStyle.crown:
      c
        ..rr(0.125, 0.315, 0.025, 0.006, _Metal.gold)
        ..rr(0.075, 0.290, 0.030, 0.004, _Metal.gold)
        ..path(
          (u) => u
            ..moveTo(0.425, 0.26)
            ..cubicTo(0.33, 0.23, 0.40, 0.20, 0.5, 0.13)
            ..cubicTo(0.60, 0.20, 0.67, 0.23, 0.575, 0.26)
            ..close(),
          _Metal.gold,
        )
        ..ring(0.5, 0.122, 0.016, AppTokens.goldDeep);
    case CapStyle.atomizer ||
        CapStyle.block ||
        CapStyle.clear ||
        CapStyle.ring ||
        CapStyle.stopper:
      break;
  }
}

class _CapPen {
  _CapPen(this.canvas, this.size, this.k);

  final Canvas canvas;
  final Size size;
  final double k;

  double get _w => size.width;
  double get _h => size.height;

  Color _edge(_Metal m) => switch (m) {
    _Metal.gold => AppTokens.goldDeep,
    _Metal.silver => _silverEdge,
    _Metal.dark || _Metal.clear => AppTokens.ink,
  };

  Paint _fill(_Metal m, Rect b) {
    if (m == _Metal.clear) {
      return Paint()..color = Colors.white.withValues(alpha: 0.78);
    }
    final stops = switch (m) {
      _Metal.gold => [_goldHi, AppTokens.gold, AppTokens.goldDeep],
      _Metal.silver => _silverStops,
      _ => _darkStops,
    };
    return Paint()
      ..shader = LinearGradient(
        colors: [stops[0], stops[1], stops[1], stops[2]],
        stops: const [0, 0.25, 0.7, 1],
      ).createShader(b);
  }

  void _draw(Path path, _Metal m) {
    canvas
      ..drawPath(path, _fill(m, path.getBounds()))
      ..drawPath(
        path,
        Paint()
          ..color = _edge(m)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6 * k
          ..strokeJoin = StrokeJoin.round,
      );
  }

  void rr(double half, double bottom, double height, double r, _Metal m) {
    _draw(
      Path()..addRRect(
        RRect.fromLTRBR(
          (0.5 - half) * _w,
          (bottom - height) * _h,
          (0.5 + half) * _w,
          bottom * _h,
          Radius.circular(r * _w),
        ),
      ),
      m,
    );
  }

  void poly(List<Offset> pts, _Metal m) => _draw(
    Path()
      ..addPolygon([for (final o in pts) Offset(o.dx * _w, o.dy * _h)], true),
    m,
  );

  void path(void Function(_Unit) build, _Metal m) {
    final p = Path();
    build(_Unit(p, _w, _h));
    _draw(p, m);
  }

  void line(
    double x1,
    double y1,
    double x2,
    double y2,
    Color color, [
    double width = 1,
  ]) => canvas.drawLine(
    Offset(x1 * _w, y1 * _h),
    Offset(x2 * _w, y2 * _h),
    Paint()
      ..color = color
      ..strokeWidth = width * k,
  );

  void ring(double cx, double cy, double rw, Color color) => canvas.drawCircle(
    Offset(cx * _w, cy * _h),
    rw * _w,
    Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2 * k,
  );
}

/// Path builder that takes unit coordinates.
class _Unit {
  _Unit(this._p, this._w, this._h);

  final Path _p;
  final double _w;
  final double _h;

  _Unit moveTo(double x, double y) {
    _p.moveTo(x * _w, y * _h);
    return this;
  }

  _Unit lineTo(double x, double y) {
    _p.lineTo(x * _w, y * _h);
    return this;
  }

  _Unit cubicTo(
    double x1,
    double y1,
    double x2,
    double y2,
    double x,
    double y,
  ) {
    _p.cubicTo(x1 * _w, y1 * _h, x2 * _w, y2 * _h, x * _w, y * _h);
    return this;
  }

  _Unit close() {
    _p.close();
    return this;
  }
}
