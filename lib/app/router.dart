import 'package:go_router/go_router.dart';

import '../features/collection/ui/add_perfume_screen.dart';
import '../features/compare/ui/compare_screen.dart';
import '../features/collection/ui/collection_screen.dart';
import '../features/collection/ui/perfume_detail_screen.dart';
import '../features/finance/ui/finance_screen.dart';
import '../features/insights/ui/scent_profile_screen.dart';
import '../features/try_list/ui/try_screen.dart';
import '../features/home/ui/home_screen.dart';
import '../features/profile/ui/home_prefs_screen.dart';
import '../features/profile/ui/profile_screen.dart';
import '../features/settings/ui/settings_screen.dart';
import '../features/recap/domain/recap.dart';
import '../features/recap/ui/recap_screen.dart';
import 'shell.dart';

GoRouter buildRouter() => GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AppShell(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(path: '/', builder: (_, _) => const HomeScreen())],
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
            GoRoute(path: '/coba', builder: (_, _) => const TryScreen()),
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
      path: '/bandingkan',
      builder: (_, state) => CompareScreen(
        initialPerfumeId: int.tryParse(state.uri.queryParameters['a'] ?? ''),
      ),
    ),
    GoRoute(path: '/pengaturan', builder: (_, _) => const SettingsScreen()),
    GoRoute(path: '/profil', builder: (_, _) => const ProfileScreen()),
    GoRoute(path: '/preferensi', builder: (_, _) => const HomePrefsScreen()),
    GoRoute(
      path: '/rekap',
      builder: (_, state) {
        final now = DateTime.now();
        final q = state.uri.queryParameters;
        final year = int.tryParse(q['y'] ?? '') ?? now.year;
        final month = int.tryParse(q['m'] ?? '');
        return RecapScreen(
          period: month == null
              ? RecapPeriod.month(year, now.month)
              : RecapPeriod.month(year, month),
        );
      },
    ),
  ],
);
