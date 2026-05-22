import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/home/main_screen.dart';
import '../features/live/live_screen.dart';
import '../features/live/replay_archive_screen.dart';
import '../features/content/content_screen.dart';
import '../features/bible/bible_screen.dart';
import '../features/courses/courses_screen.dart';
import '../features/community/cells_screen.dart';
import '../features/spiritual/prayer_screen.dart';
import '../features/spiritual/testimony_screen.dart';
import '../features/discovery/discovery_screen.dart';
import '../features/notifications/notifications_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/shop/shop_screen.dart';
import '../features/giving/giving_screen.dart';
import '../features/admin/admin_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final goRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScreen(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const HomeContent(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/live',
              builder: (context, state) => const LiveScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/bible',
              builder: (context, state) => const BibleScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/cells',
              builder: (context, state) => const CellsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
    // Routes outside the bottom bar but still accessible
    GoRoute(path: '/replays', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const ReplayArchiveScreen()),
    GoRoute(path: '/content', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const ContentScreen()),
    GoRoute(path: '/courses', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const CoursesScreen()),
    GoRoute(path: '/prayer', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const PrayerScreen()),
    GoRoute(path: '/testimonies', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const TestimonyScreen()),
    GoRoute(path: '/discovery', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const DiscoveryScreen()),
    GoRoute(path: '/notifications', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const NotificationsScreen()),
    GoRoute(path: '/shop', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const ShopScreen()),
    GoRoute(path: '/giving', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const GivingScreen()),
    GoRoute(path: '/admin', parentNavigatorKey: _rootNavigatorKey, builder: (context, state) => const AdminScreen()),
  ],
);
