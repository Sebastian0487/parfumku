import 'package:flutter/material.dart';

import 'glow_card.dart';

/// Kartu isi biasa: putih dengan bayangan lembut (LGDS list tile).
class AppCard extends StatelessWidget {
  const AppCard({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GlowCard(onTap: onTap, child: child);
}
