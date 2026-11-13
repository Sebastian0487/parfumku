import 'package:go_router/go_router.dart';

import 'placeholder_screen.dart';
import 'shell.dart';

GoRouter buildRouter() => GoRouter(
      initialLocation: '/',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) => AppShell(shell: shell),
          branches: [
            StatefulShellBranch(routes: [
              GoRoute(
                path: '/',
                builder: (_, _) => const PlaceholderScreen('Beranda'),
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                path: '/koleksi',
                builder: (_, _) => const PlaceholderScreen('Koleksi'),
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                path: '/rekomendasi',
                builder: (_, _) => const PlaceholderScreen('Rekomendasi'),
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                path: '/keuangan',
                builder: (_, _) => const PlaceholderScreen('Keuangan'),
              ),
            ]),
          ],
        ),
        GoRoute(
          path: '/profil-aroma',
          builder: (_, _) => const PlaceholderScreen('Profil Aroma'),
        ),
        GoRoute(
          path: '/pengaturan',
          builder: (_, _) => const PlaceholderScreen('Pengaturan'),
        ),
      ],
    );
