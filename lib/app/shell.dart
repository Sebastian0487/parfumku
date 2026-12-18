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

const _activeGlow = [
  BoxShadow(color: Color(0x662E9142), offset: Offset(0, 6), blurRadius: 12),
];

class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onHome = shell.currentIndex == 0;
    final hasHero = ref.watch(currentHeroEntryProvider) != null;
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final dur = reduce ? Duration.zero : AppTokens.durNav;
    // Half of the spray button rises above the pill, so the bar reserves it.
    final fabRise = onHome ? AppTokens.sprayFabSize / 2 : 0.0;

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
            borderRadius: BorderRadius.circular(AppTokens.radiusLg),
            onTap: () => shell.goBranch(i, initialLocation: selected),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: dur,
                  curve: Curves.easeOutCubic,
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: selected ? AppTokens.gLeaf : null,
                    shape: BoxShape.circle,
                    boxShadow: selected ? _activeGlow : const [],
                  ),
                  child: ImageIcon(
                    AssetImage(icon),
                    size: 22,
                    color: selected ? AppTokens.onBrand : AppTokens.inkMuted,
                  ),
                ),
                const SizedBox(height: 2),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      height: 16 / 11,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      color: selected ? AppTokens.ink : AppTokens.inkMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: shell,
      bottomNavigationBar: SafeArea(
        top: false,
        child: AnimatedContainer(
          duration: dur,
          curve: Curves.easeOutCubic,
          height: AppTokens.sizeNav + AppTokens.gutter + fabRise,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: AppTokens.gutter,
                right: AppTokens.gutter,
                bottom: AppTokens.gutter,
                height: AppTokens.sizeNav,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppTokens.surface,
                    borderRadius: BorderRadius.circular(AppTokens.radiusPill),
                    boxShadow: AppTokens.shadowNav,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTokens.spacingSm,
                    ),
                    child: Row(
                      children: [
                        item(0),
                        item(1),
                        AnimatedContainer(
                          duration: dur,
                          curve: Curves.easeOutCubic,
                          width: onHome ? AppTokens.sprayFabSize + 8 : 0,
                        ),
                        item(2),
                        item(3),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: AnimatedSwitcher(
                    duration: dur,
                    transitionBuilder: (child, anim) => ScaleTransition(
                      scale: anim,
                      child: FadeTransition(opacity: anim, child: child),
                    ),
                    child: onHome
                        ? GlowButton(
                            key: const Key('sprayFab'),
                            variant: GlowButtonVariant.tangerine,
                            circle: true,
                            size: AppTokens.sprayFabSize,
                            semanticLabel: 'Semprot parfum utama',
                            onPressed: hasHero
                                ? () => sprayHeroOnce(context, ref)
                                : null,
                            onLongPress: hasHero
                                ? () => openHeroSpraySheet(context, ref)
                                : null,
                            child: const ImageIcon(
                              AssetImage('assets/icon/perfume-spray.png'),
                              size: 30,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
