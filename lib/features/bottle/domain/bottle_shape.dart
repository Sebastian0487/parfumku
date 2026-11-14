import 'dart:ui';

import '../../../core/theme/app_tokens.dart';
import '../../insights/domain/scent_dna.dart';

enum BottleShape {
  kotak('Kotak klasik'),
  bulat('Bulat'),
  tabung('Tabung tinggi'),
  flask('Flask pipih'),
  oktagonal('Oktagonal');

  const BottleShape(this.label);
  final String label;

  static BottleShape fromName(String? name) => BottleShape.values.firstWhere(
    (s) => s.name == name,
    orElse: () => BottleShape.kotak,
  );
}

class BottlePaths {
  const BottlePaths({
    required this.body,
    required this.neck,
    required this.cap,
  });

  final Path body;
  final Path neck;
  final Path cap;
}

Path _poly(List<Offset> points, Size s) {
  final p = Path()
    ..moveTo(points.first.dx * s.width, points.first.dy * s.height);
  for (final o in points.skip(1)) {
    p.lineTo(o.dx * s.width, o.dy * s.height);
  }
  return p..close();
}

Path _rrect(double l, double t, double r, double b, double radius, Size s) =>
    Path()..addRRect(
      RRect.fromLTRBR(
        l * s.width,
        t * s.height,
        r * s.width,
        b * s.height,
        Radius.circular(radius * s.width),
      ),
    );

BottlePaths bottlePaths(BottleShape shape, Size s) {
  switch (shape) {
    case BottleShape.kotak:
      return BottlePaths(
        body: _rrect(0.12, 0.27, 0.88, 1.0, 0.07, s),
        neck: _rrect(0.40, 0.19, 0.60, 0.28, 0.01, s),
        cap: _rrect(0.28, 0.02, 0.72, 0.19, 0.04, s),
      );
    case BottleShape.bulat:
      return BottlePaths(
        body: Path()
          ..addOval(
            Rect.fromLTRB(
              0.06 * s.width,
              0.30 * s.height,
              0.94 * s.width,
              s.height,
            ),
          ),
        neck: _rrect(0.42, 0.21, 0.58, 0.33, 0.01, s),
        cap: _rrect(0.33, 0.03, 0.67, 0.21, 0.12, s),
      );
    case BottleShape.tabung:
      return BottlePaths(
        body: _rrect(0.26, 0.22, 0.74, 1.0, 0.16, s),
        neck: _rrect(0.42, 0.15, 0.58, 0.23, 0.01, s),
        cap: _rrect(0.35, 0.0, 0.65, 0.15, 0.05, s),
      );
    case BottleShape.flask:
      final w = s.width;
      final h = s.height;
      return BottlePaths(
        body: Path()
          ..moveTo(0.40 * w, 0.30 * h)
          ..quadraticBezierTo(0.10 * w, 0.32 * h, 0.10 * w, 0.48 * h)
          ..lineTo(0.12 * w, 0.92 * h)
          ..quadraticBezierTo(0.13 * w, h, 0.22 * w, h)
          ..lineTo(0.78 * w, h)
          ..quadraticBezierTo(0.87 * w, h, 0.88 * w, 0.92 * h)
          ..lineTo(0.90 * w, 0.48 * h)
          ..quadraticBezierTo(0.90 * w, 0.32 * h, 0.60 * w, 0.30 * h)
          ..close(),
        neck: _rrect(0.40, 0.20, 0.60, 0.31, 0.01, s),
        cap: _rrect(0.32, 0.04, 0.68, 0.20, 0.02, s),
      );
    case BottleShape.oktagonal:
      return BottlePaths(
        body: _poly(const [
          Offset(0.26, 0.27),
          Offset(0.74, 0.27),
          Offset(0.90, 0.40),
          Offset(0.90, 0.87),
          Offset(0.74, 1.0),
          Offset(0.26, 1.0),
          Offset(0.10, 0.87),
          Offset(0.10, 0.40),
        ], s),
        neck: _rrect(0.41, 0.19, 0.59, 0.28, 0.01, s),
        cap: _poly(const [
          Offset(0.38, 0.02),
          Offset(0.62, 0.02),
          Offset(0.70, 0.08),
          Offset(0.70, 0.19),
          Offset(0.30, 0.19),
          Offset(0.30, 0.08),
        ], s),
      );
  }
}

double liquidTop(Rect body, double fraction) {
  final f = fraction.isNaN ? 0.0 : fraction.clamp(0.0, 1.0);
  return body.bottom - body.height * f;
}

Color liquidColor(ScentFamily? family) => switch (family) {
  ScentFamily.segar => AppTokens.familySegar,
  ScentFamily.manis => AppTokens.familyManis,
  ScentFamily.bunga => AppTokens.familyBunga,
  ScentFamily.kayu => AppTokens.familyKayu,
  ScentFamily.hangat => AppTokens.familyHangat,
  null => AppTokens.familyLainnya,
};
