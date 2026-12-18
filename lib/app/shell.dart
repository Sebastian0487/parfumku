import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_tokens.dart';
import '../core/widgets/glow_button.dart';
import '../features/home/ui/spray_action.dart';
import '../features/profile/ui/profile_providers.dart';

const _destinations = [
  ('assets/icon/home.png', 'Beranda'),
  ('assets/icon/collection.png', 'Koleksi'),
  ('assets/icon/test.png', 'Coba'),
  ('assets/icon/wallet.png', 'Keuangan'),
];

class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onHome = shell.currentIndex == 0;
    final hasHero = ref.watch(currentHeroEntryProvider) != null;

    Widget item(int i) {
      final (icon, label) = _destinations[i];
      final selected = shell.currentIndex == i;
      return Expanded(
        child: Semantics(
          selected: selected,
          button: true,
          label: label,
          excludeSemantics: true,
          child: InkWell(
            borderRadius: BorderRadius.circular(AppTokens.radiusMd),
            onTap: () => shell.goBranch(i, initialLocation: selected),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppTokens.spacingSm,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    duration: AppTokens.durNav,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? AppTokens.brandLight : Colors.transparent,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: ImageIcon(
                      AssetImage(icon),
                      color: selected ? AppTokens.ink : AppTokens.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      color: selected ? AppTokens.ink : AppTokens.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: shell,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: onHome
          ? GlowButton(
              key: const Key('sprayFab'),
              variant: GlowButtonVariant.tangerine,
              circle: true,
              size: AppTokens.sprayFabSize,
              semanticLabel: 'Semprot parfum utama',
              onPressed: hasHero ? () => sprayHeroOnce(context, ref) : null,
              onLongPress: hasHero
                  ? () => openHeroSpraySheet(context, ref)
                  : null,
              child: const ImageIcon(
                AssetImage('assets/icon/perfume-spray.png'),
                size: 30,
              ),
            )
          : null,
      bottomNavigationBar: BottomAppBar(
        color: AppTokens.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingSm),
        shape: onHome ? const CircularNotchedRectangle() : null,
        notchMargin: 8,
        child: Row(
          children: [
            item(0),
            item(1),
            AnimatedContainer(
              duration: AppTokens.durNav,
              width: onHome ? AppTokens.sprayFabSize + AppTokens.spacingMd : 0,
            ),
            item(2),
            item(3),
          ],
        ),
      ),
    );
  }
}
