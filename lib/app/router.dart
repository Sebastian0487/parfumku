import 'package:go_router/go_router.dart';

import '../features/collection/ui/add_perfume_screen.dart';
import '../features/collection/ui/collection_screen.dart';
import '../features/collection/ui/perfume_detail_screen.dart';
import '../features/finance/ui/finance_screen.dart';
import '../features/insights/ui/scent_profile_screen.dart';
import '../features/recommendation/ui/recommendation_screen.dart';
import 'placeholder_screen.dart';
import 'shell.dart';

GoRouter buildRouter() => GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AppShell(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (_, _) => const PlaceholderScreen('Beranda'),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/koleksi',
              builder: (_, _) => const CollectionScreen(),
              routes: [
                GoRoute(
                  path: 'tambah',
                  builder: (_, _) => const AddPerfumeScreen(),
                ),
                GoRoute(
                  path: ':perfumeId',
                  builder: (_, state) => PerfumeDetailScreen(
                    perfumeId: int.parse(state.pathParameters['perfumeId']!),
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/rekomendasi',
              builder: (_, _) => const RecommendationScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/keuangan',
              builder: (_, _) => const FinanceScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/profil-aroma',
      builder: (_, _) => const ScentProfileScreen(),
    ),
    GoRoute(
      path: '/pengaturan',
      builder: (_, _) => const PlaceholderScreen('Pengaturan'),
    ),
  ],
);
