import 'package:notice_101_app/core/core.dart';
import 'package:notice_101_app/features/notice_board/presentation/views/screen/notice_board_screen.dart';
class AppRouting {
  AppRouting._();

  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: RoutesPath.noticeBoardScreen,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RoutesPath.noticeBoardScreen,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const NoticeBoardScreen(),
        ),
      ),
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
