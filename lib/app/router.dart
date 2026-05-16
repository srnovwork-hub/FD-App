import 'package:go_router/go_router.dart';

import '../core/constants/route_constants.dart';
import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/checklist/checklist_screen.dart';
import '../presentation/screens/dashboard/dashboard_screen.dart';
import '../presentation/screens/pass_on/incoming_pass_on_screen.dart';
import '../presentation/screens/pass_on/pass_on_feed_screen.dart';
import '../presentation/screens/settings/settings_screen.dart';
import '../presentation/screens/trackers/trackers_screen.dart';

final appRouter = GoRouter(
  initialLocation: RouteConstants.login,
  routes: [
    GoRoute(
      path: RouteConstants.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: RouteConstants.dashboard,
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: RouteConstants.incomingPassOn,
      builder: (context, state) => const IncomingPassOnScreen(),
    ),
    GoRoute(
      path: RouteConstants.checklist,
      builder: (context, state) => const ChecklistScreen(),
    ),
    GoRoute(
      path: RouteConstants.passOn,
      builder: (context, state) => const PassOnFeedScreen(),
    ),
    GoRoute(
      path: RouteConstants.trackers,
      builder: (context, state) => const TrackersScreen(),
    ),
    GoRoute(
      path: RouteConstants.settings,
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
