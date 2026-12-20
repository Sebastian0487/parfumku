import 'dart:ui';

import '../../../core/theme/app_tokens.dart';
import '../../insights/domain/scent_dna.dart';

enum BottleShape {
  kotak('Insp. by Dior Sauvage'),
  bulat('Insp. by Marc Jacobs'),
  tabung('Insp. by CK One'),
  flask('Insp. by Armani'),
  oktagonal('Insp. by Flowerbomb'),
  torso('Insp. by J.P. Gaultier'),
  persegi('Insp. by Tom Ford'),
  bahu('Insp. by Bvlgari'),
  lonjong('Insp. by Hermès'),
  lebar('Insp. by Byredo'),
  apotek('Insp. by Margiela'),
  menara('Insp. by Creed'),
  koin('Insp. by LV'),
  amfora('Insp. by Dior'),
  beralur('Insp. by YSL'),
  batangan('Insp. by Rabanne'),
  attar('Insp. by Attar'),
  bersudut('Insp. by Chanel'),
  berfaset('Insp. by Versace');

  const BottleShape(this.label);
  final String label;

  static BottleShape fromName(String? name) => BottleShape.values.firstWhere(
    (s) => s.name == name,
    orElse: () => BottleShape.kotak,
  );
}

const kFloorY = 0.90;

enum CapStyle {
  atomizer,
  block,
  clear,
  ring,
  stopper,
  silverTall,
  octagon,
  goldDisc,
  bar,
  ribbed,
  wideGold,
  drum,
  crown,
}

enum LabelStyle { paper, gold }

class BottlePaths {
  const BottlePaths({
    required this.body,
    required this.collarY,
    required this.collarHalf,
    this.facets = const [],
    this.cap = CapStyle.atomizer,
    this.label,
    this.labelStyle = LabelStyle.gold,
    this.lines = const [],
  });

  final Path body;
  final double collarY;
  final double collarHalf;
  final List<Offset> facets;
  final CapStyle cap;

  /// Blank label plate in unit coordinates (no text, no logo).
  final Rect? label;
  final LabelStyle labelStyle;

  /// Extra thin lines in unit coordinates: x1, y1, x2, y2.
  final List<List<double>> lines;
}

List<Offset> _facetsOf(List<Offset> outer, Size s) => [
  for (final o in outer) Offset(o.dx * s.width, o.dy * s.height),
  for (final o in outer.reversed) Offset((1 - o.dx) * s.width, o.dy * s.height),
];

Path _mirrored(Size s, double topY, List<List<double>> segs) {
  Offset at(double x, double y) => Offset(x * s.width, y * s.height);
  Offset mirror(double x, double y) => at(1 - x, y);

  final path = Path()..moveTo(0.5 * s.width, topY * s.height);
  final starts = <List<double>>[];
  var prev = [0.5, topY];
  for (final seg in segs) {
    starts.add(prev);
    if (seg.length == 2) {
      final p = at(seg[0], seg[1]);
      path.lineTo(p.dx, p.dy);
    } else {
      final c1 = at(seg[0], seg[1]);
      final c2 = at(seg[2], seg[3]);
      final e = at(seg[4], seg[5]);
      path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, e.dx, e.dy);
    }
    prev = [seg[seg.length - 2], seg[seg.length - 1]];
  }
  for (var i = segs.length - 1; i >= 0; i--) {
    final seg = segs[i];
    final back = mirror(starts[i][0], starts[i][1]);
    if (seg.length == 2) {
      path.lineTo(back.dx, back.dy);
    } else {
      final c2 = mirror(seg[2], seg[3]);
      final c1 = mirror(seg[0], seg[1]);
      path.cubicTo(c2.dx, c2.dy, c1.dx, c1.dy, back.dx, back.dy);
    }
  }
  return path..close();
}

BottlePaths bottlePaths(BottleShape shape, Size s) {
  switch (shape) {
    case BottleShape.kotak:
      return BottlePaths(
        collarY: 0.27,
        collarHalf: 0.17,
        body: _mirrored(s, 0.27, const [
          [0.64, 0.27],
          [0.70, 0.30, 0.90, 0.29, 0.91, 0.41],
          [0.86, 0.855],
          [0.855, 0.895, 0.82, 0.903, 0.72, 0.903],
          [0.62, 0.905, 0.56, 0.905, 0.5, 0.905],
        ]),
      );
    case BottleShape.bulat:
      return BottlePaths(
        collarY: 0.29,
        collarHalf: 0.12,
        body: _mirrored(s, 0.29, const [
          [0.585, 0.29],
          [0.585, 0.345],
          [0.82, 0.36, 0.95, 0.48, 0.95, 0.63],
          [0.95, 0.80, 0.78, 0.905, 0.5, 0.905],
        ]),
      );
    case BottleShape.tabung:
      return BottlePaths(
        collarY: 0.23,
        collarHalf: 0.13,
        body: _mirrored(s, 0.23, const [
          [0.62, 0.23],
          [0.71, 0.23, 0.75, 0.26, 0.75, 0.32],
          [0.75, 0.86],
          [0.75, 0.893, 0.72, 0.905, 0.67, 0.905],
          [0.5, 0.905],
        ]),
      );
    case BottleShape.flask:
      return BottlePaths(
        collarY: 0.29,
        collarHalf: 0.13,
        body: _mirrored(s, 0.29, const [
          [0.61, 0.29],
          [0.66, 0.35, 0.92, 0.33, 0.93, 0.47],
          [0.95, 0.63, 0.91, 0.80, 0.87, 0.86],
          [0.845, 0.895, 0.79, 0.905, 0.70, 0.905],
          [0.5, 0.905],
        ]),
      );
    case BottleShape.oktagonal:
      const outer = [
        Offset(0.66, 0.27),
        Offset(0.91, 0.39),
        Offset(0.91, 0.79),
        Offset(0.70, 0.905),
      ];
      return BottlePaths(
        collarY: 0.27,
        collarHalf: 0.15,
        body: _mirrored(s, 0.27, [
          for (final o in outer) [o.dx, o.dy],
          const [0.5, 0.905],
        ]),
        facets: [
          for (final o in outer) Offset(o.dx * s.width, o.dy * s.height),
          for (final o in outer.reversed)
            Offset((1 - o.dx) * s.width, o.dy * s.height),
        ],
      );
    case BottleShape.torso:
      return BottlePaths(
        collarY: 0.24,
        collarHalf: 0.12,
        body: _mirrored(s, 0.24, const [
          [0.585, 0.24],
          [0.59, 0.27, 0.61, 0.29, 0.67, 0.305],
          [0.78, 0.33, 0.88, 0.34, 0.915, 0.375],
          [0.95, 0.40, 0.955, 0.45, 0.94, 0.50],
          [0.92, 0.58, 0.81, 0.62, 0.80, 0.665],
          [0.785, 0.72, 0.865, 0.79, 0.865, 0.86],
          [0.865, 0.895, 0.83, 0.905, 0.73, 0.905],
          [0.5, 0.908],
        ]),
      );
    case BottleShape.persegi:
      return BottlePaths(
        collarY: 0.38,
        collarHalf: 0.12,
        cap: CapStyle.block,
        body: _mirrored(s, 0.38, const [
          [0.70, 0.38],
          [0.722, 0.38, 0.735, 0.386, 0.735, 0.40],
          [0.735, 0.888],
          [0.735, 0.90, 0.725, 0.905, 0.70, 0.905],
          [0.5, 0.905],
        ]),
      );
    case BottleShape.bahu:
      return BottlePaths(
        collarY: 0.355,
        collarHalf: 0.15,
        cap: CapStyle.clear,
        body: _mirrored(s, 0.355, const [
          [0.78, 0.358, 0.86, 0.365, 0.875, 0.40],
          [0.885, 0.86],
          [0.885, 0.895, 0.85, 0.905, 0.76, 0.905],
          [0.5, 0.908],
        ]),
      );
    case BottleShape.lonjong:
      return BottlePaths(
        collarY: 0.34,
        collarHalf: 0.12,
        cap: CapStyle.ring,
        body: _mirrored(s, 0.34, const [
          [0.75, 0.34],
          [0.84, 0.34, 0.87, 0.37, 0.87, 0.43],
          [0.87, 0.82],
          [0.87, 0.88, 0.84, 0.905, 0.75, 0.905],
          [0.5, 0.905],
        ]),
      );
    case BottleShape.lebar:
      return BottlePaths(
        collarY: 0.42,
        collarHalf: 0.17,
        cap: CapStyle.block,
        body: _mirrored(s, 0.42, const [
          [0.67, 0.42],
          [0.95, 0.435],
          [0.965, 0.437, 0.97, 0.445, 0.97, 0.455],
          [0.97, 0.89],
          [0.97, 0.903, 0.96, 0.905, 0.94, 0.905],
          [0.5, 0.905],
        ]),
      );
    case BottleShape.apotek:
      return BottlePaths(
        collarY: 0.30,
        collarHalf: 0.13,
        cap: CapStyle.stopper,
        body: _mirrored(s, 0.30, const [
          [0.63, 0.30],
          [0.63, 0.36],
          [0.64, 0.385, 0.82, 0.38, 0.82, 0.46],
          [0.82, 0.86],
          [0.82, 0.895, 0.79, 0.905, 0.72, 0.905],
          [0.5, 0.905],
        ]),
      );
    case BottleShape.menara:
      return BottlePaths(
        collarY: 0.366,
        collarHalf: 0.13,
        cap: CapStyle.silverTall,
        lines: const [
          [0.095, 0.84, 0.905, 0.84],
        ],
        body: _mirrored(s, 0.366, const [
          [0.63, 0.366],
          [0.75, 0.41, 0.91, 0.45, 0.91, 0.53],
          [0.905, 0.835],
          [0.94, 0.842, 0.94, 0.89, 0.915, 0.898],
          [0.90, 0.905, 0.88, 0.905, 0.84, 0.905],
          [0.5, 0.905],
        ]),
      );
    case BottleShape.koin:
      return BottlePaths(
        collarY: 0.325,
        collarHalf: 0.14,
        cap: CapStyle.drum,
        body: _mirrored(s, 0.325, const [
          [0.64, 0.325],
          [0.76, 0.325, 0.80, 0.34, 0.80, 0.40],
          [0.80, 0.86],
          [0.80, 0.89, 0.78, 0.905, 0.72, 0.905],
          [0.5, 0.905],
        ]),
      );
    case BottleShape.amfora:
      return BottlePaths(
        collarY: 0.225,
        collarHalf: 0.075,
        cap: CapStyle.goldDisc,
        body: _mirrored(s, 0.225, const [
          [0.575, 0.225],
          [0.575, 0.40],
          [0.575, 0.50, 0.89, 0.46, 0.89, 0.60],
          [0.89, 0.74, 0.74, 0.80, 0.68, 0.895],
          [0.675, 0.903, 0.66, 0.905, 0.62, 0.905],
          [0.5, 0.905],
        ]),
      );
    case BottleShape.beralur:
      return BottlePaths(
        collarY: 0.333,
        collarHalf: 0.15,
        cap: CapStyle.ribbed,
        label: const Rect.fromLTRB(0.40, 0.56, 0.60, 0.70),
        body: _mirrored(s, 0.333, const [
          [0.74, 0.333],
          [0.80, 0.333, 0.82, 0.340, 0.82, 0.375],
          [0.82, 0.875],
          [0.82, 0.895, 0.805, 0.905, 0.77, 0.905],
          [0.5, 0.905],
        ]),
      );
    case BottleShape.batangan:
      return BottlePaths(
        collarY: 0.262,
        collarHalf: 0.10,
        cap: CapStyle.bar,
        label: const Rect.fromLTRB(0.40, 0.45, 0.60, 0.62),
        lines: const [
          [0.165, 0.33, 0.835, 0.33],
        ],
        body: _mirrored(s, 0.262, const [
          [0.72, 0.262],
          [0.835, 0.33],
          [0.845, 0.875],
          [0.82, 0.905],
          [0.5, 0.905],
        ]),
        facets: _facetsOf(const [
          Offset(0.72, 0.262),
          Offset(0.835, 0.33),
          Offset(0.845, 0.875),
          Offset(0.82, 0.905),
        ], s),
      );
    case BottleShape.attar:
      return BottlePaths(
        collarY: 0.315,
        collarHalf: 0.125,
        cap: CapStyle.crown,
        body: _mirrored(s, 0.315, const [
          [0.575, 0.315],
          [0.575, 0.37],
          [0.60, 0.42, 0.94, 0.45, 0.94, 0.65],
          [0.94, 0.82, 0.88, 0.905, 0.72, 0.905],
          [0.5, 0.905],
        ]),
      );
    case BottleShape.bersudut:
      return BottlePaths(
        collarY: 0.37,
        collarHalf: 0.085,
        cap: CapStyle.octagon,
        label: const Rect.fromLTRB(0.31, 0.55, 0.69, 0.75),
        labelStyle: LabelStyle.paper,
        body: _mirrored(s, 0.37, const [
          [0.80, 0.37],
          [0.86, 0.41],
          [0.86, 0.865],
          [0.82, 0.905],
          [0.5, 0.905],
        ]),
        facets: _facetsOf(const [
          Offset(0.80, 0.37),
          Offset(0.86, 0.41),
          Offset(0.86, 0.865),
          Offset(0.82, 0.905),
        ], s),
      );
    case BottleShape.berfaset:
      return BottlePaths(
        collarY: 0.33,
        collarHalf: 0.12,
        cap: CapStyle.wideGold,
        label: const Rect.fromLTRB(0.38, 0.50, 0.62, 0.70),
        body: _mirrored(s, 0.33, const [
          [0.69, 0.33],
          [0.83, 0.39],
          [0.83, 0.84],
          [0.76, 0.905],
          [0.5, 0.905],
        ]),
        facets: _facetsOf(const [
          Offset(0.69, 0.33),
          Offset(0.83, 0.39),
          Offset(0.83, 0.84),
          Offset(0.76, 0.905),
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
