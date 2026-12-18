import 'package:flutter/material.dart';

import '../../../core/theme/app_tokens.dart';
import '../../bottle/domain/bottle_shape.dart';
import '../../insights/domain/scent_dna.dart';

/// Warna cairan untuk aroma utama (data, bukan tema).
Color perfumeColor(String? mainAccord) =>
    liquidColor(mainAccord == null ? null : familyOf(mainAccord));

/// Ikon kotak 52px untuk baris daftar: gradien dari warna keluarga aroma.
class PerfumeBadge extends StatelessWidget {
  const PerfumeBadge({super.key, required this.color, this.size = 52});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.lerp(color, Colors.white, 0.35)!, color],
        ),
      ),
      child: Icon(
        Icons.water_drop_outlined,
        size: size * 0.46,
        color: AppTokens.ink,
      ),
    );
  }
}
