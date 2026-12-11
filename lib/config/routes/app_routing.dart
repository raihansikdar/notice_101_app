import 'package:go_router/go_router.dart';

import 'package:notice_101_app/config/routes/routes_path.dart';
import 'package:notice_101_app/core/core.dart';


class AppRouting {
  AppRouting._();

  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: RoutesPath.splashScreen,
    debugLogDiagnostics: true,
    routes: [
      // GoRoute(
      //   path: RoutesPath.splashScreen,
      //   pageBuilder: (context, state) => _buildPage(
      //     context,
      //     state,
      //     const SplashScreen(),
      //   ),
      // ),
      //
      // GoRoute(
      //   path: RoutesPath.loginScreen,
      //   pageBuilder: (context, state) => _buildPage(
      //     context,
      //     state,
      //     const LoginScreen(),
      //   ),
      // ),
      //
      //
      // GoRoute(
      //   path: RoutesPath.dashBoardScreen,
      //   pageBuilder: (context, state) => _buildPage(
      //     context,
      //     state,
      //     const DashboardScreen(),
      //   ),
      // ),
      // GoRoute(
      //   path: RoutesPath.settingsScreen,
      //   pageBuilder: (context, state) => _buildPage(
      //     context,
      //     state,
      //     const SettingsScreen(),
      //   ),
      // ),
      //
      // GoRoute(
      //   path: RoutesPath.newsDetailsScreen,
      //   pageBuilder: (context, state) => _buildPage(
      //     context,
      //     state,
      //     const NewsDetailsScreen(),
      //   ),
      // ),  GoRoute(
      //   path: RoutesPath.newsCategoryScreen,
      //   pageBuilder: (context, state) {
      //
      //     final pageType = state.extra as String;
      //
      //    return _buildPage(
      //       context,
      //       state,
      //        NewsCategoryScreen(pageType: pageType,),
      //     );
      //
      //   }
      // ),


    ],
  );


  static CustomTransitionPage _buildPage(
      BuildContext context, GoRouterState state, Widget child,) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 150),
    );
  }
}
