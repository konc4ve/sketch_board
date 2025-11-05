import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sketch_board/core/notifications/domain/repositories/notification_repository.dart';
import 'package:sketch_board/feature/auth/domain/repositories/auth_repository.dart';
import 'package:sketch_board/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:sketch_board/feature/drawing_editor/domain/repositories/drawing_editor_repository.dart';
import 'package:sketch_board/feature/gallery/domain/repositories/gallery_repository.dart';
import 'package:sketch_board/router/app_router_notifier.dart';

class DrawingsApp extends StatelessWidget {
  final AuthRepository authRepository;
  final AuthBloc authBloc;
  final GoRouter router;
  final AppRouterNotifier notifier;
  final GalleryRepository galleryRepository;
  final DrawingEditorRepository drawingEditorRepository;
  final NotificationRepository notificationRepository;

  const DrawingsApp({
    required this.notificationRepository,
    required this.drawingEditorRepository,
    required this.galleryRepository,
    required this.notifier,
    required this.router,
    required this.authBloc,
    required this.authRepository,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: notificationRepository),
        RepositoryProvider.value(value: drawingEditorRepository),
        RepositoryProvider.value(value: galleryRepository),
        RepositoryProvider.value(value: authRepository),
      ],
      child: BlocProvider.value(
        value: authBloc,
        child: SketchBoardAppView(notifier: notifier, router: router),
      ),
    );
  }
}

class SketchBoardAppView extends StatelessWidget {
  const SketchBoardAppView({
    required this.notifier,
    required this.router,
    super.key,
  });
  final GoRouter router;
  final AppRouterNotifier notifier;
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: TextTheme(
          titleLarge: TextStyle(
            fontSize: 20,
            color: Colors.white.withAlpha(200),
          ),
        ),
      ),
    );
  }
}
