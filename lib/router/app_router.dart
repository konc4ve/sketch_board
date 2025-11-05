import 'package:go_router/go_router.dart';
import 'package:sketch_board/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:sketch_board/feature/auth/presentation/pages/pages.dart';
import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';
import 'package:sketch_board/feature/gallery/presentation/pages/gallery_page.dart';
import 'package:sketch_board/feature/drawing_editor/presentation/pages/drawing_editor_page.dart';
import 'package:sketch_board/router/app_router_notifier.dart';
import 'package:sketch_board/router/router_paths.dart';

class AppRouter {
  final AppRouterNotifier appRouterNotifier;
  AppRouter({required this.appRouterNotifier});

  late final router = GoRouter(
    refreshListenable: appRouterNotifier,
    initialLocation: RoutePaths.gallery,
    redirect: (context, state) {
      final authState = appRouterNotifier.authState;
      final loggedIn = appRouterNotifier.isAuthenticated;
      final loc = state.matchedLocation;

      final isLogin = loc.startsWith(RoutePaths.login);
      final isRegistration = loc.startsWith(RoutePaths.registration);

      if (authState is AuthError) {
        return null;
      }

      if (authState is AuthLoading || authState is AuthInitial) {
        return null;
      }

      if (loggedIn && (isRegistration || isLogin)) {
        return RoutePaths.gallery;
      }

      if (!loggedIn && !isRegistration && !isLogin) {
        return RoutePaths.login;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: RoutePaths.loading,
        builder: (context, state) => LoadingPage(),
      ),
      GoRoute(path: RoutePaths.login, builder: (context, state) => LoginPage()),
      GoRoute(
        path: RoutePaths.registration,
        builder: (context, state) => RegistrationPage(),
      ),
      GoRoute(
        path: RoutePaths.gallery,
        builder: (context, state) {
          final authState = appRouterNotifier.authState;
          if (authState is AuthAuthenticated) {
            return GalleryPage();
          }
          return LoadingPage();
        },
        routes: [
          GoRoute(
            path: RoutePaths.imageEditor,
            builder: (context, state) {
              final drawing = state.extra as DrawingEntity?;
              return DrawingEditorPage(drawing: drawing);
            },
          ),
        ],
      ),
    ],
  );
}
