import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sketch_board/app/app.dart';
import 'package:sketch_board/app/app_bloc_observer.dart';
import 'package:sketch_board/core/notifications/data/datasources/local_notifications_datasource.dart';
import 'package:sketch_board/core/notifications/data/repositories/notification_repository_impl.dart';
import 'package:sketch_board/core/notifications/domain/usecases/init_notifications.dart';
import 'package:sketch_board/feature/auth/data/datasources/firebase_auth_datasource.dart';
import 'package:sketch_board/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:sketch_board/feature/auth/domain/repositories/auth_repository.dart';
import 'package:sketch_board/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:sketch_board/feature/drawing_editor/data/datasources/drawing_editor_firestore_datasource.dart';
import 'package:sketch_board/feature/drawing_editor/data/datasources/drawing_editor_storage_datasource.dart';
import 'package:sketch_board/feature/drawing_editor/data/datasources/image_gallery_saver.dart';
import 'package:sketch_board/feature/drawing_editor/data/datasources/image_picker_datasource.dart';
import 'package:sketch_board/feature/drawing_editor/data/repositories/drawing_editor_repository_impl.dart';
import 'package:sketch_board/feature/drawing_editor/domain/repositories/drawing_editor_repository.dart';
import 'package:sketch_board/feature/gallery/data/datasources/drawing_firestore_datasource.dart';
import 'package:sketch_board/feature/gallery/data/datasources/drawing_storage_datasource.dart';
import 'package:sketch_board/feature/gallery/data/repositories/gallery_repository_impl.dart';
import 'package:sketch_board/feature/gallery/domain/repositories/gallery_repository.dart';

import 'package:sketch_board/firebase_options.dart';
import 'package:sketch_board/router/app_router.dart';
import 'package:sketch_board/router/app_router_notifier.dart';
import 'package:firebase_storage/firebase_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Bloc.observer = AppBlocObserver();

  //Firebase emulators
  FirebaseAuth.instance.useAuthEmulator('10.0.2.2', 9099);
  FirebaseFirestore.instance.useFirestoreEmulator('10.0.2.2', 8081);
  FirebaseStorage.instance.useStorageEmulator('10.0.2.2', 9199);

  
  //Firebase Auth
  final FirebaseAuthDatasource firebaseAuthDatasource =
      FirebaseAuthDatasourceImpl(firebaseAuth: FirebaseAuth.instance);
  final AuthRepository authRepository = AuthRepositoryImpl(
    firebaseAuthDatasource: firebaseAuthDatasource,
  );

  final AuthBloc authBloc = AuthBloc(authRepository: authRepository)
    ..add(AuthStateChangesRequested());

  final AppRouterNotifier appRouterNotifier = AppRouterNotifier(
    authBloc: authBloc,
  );

  final router = AppRouter(appRouterNotifier: appRouterNotifier).router;

  // Gallery Data
  final DrawingFirestoreDatasource firestoreDs = DrawingFirestoreDatasourceImpl(
    firestore: FirebaseFirestore.instance,
  );
  final DrawingStorageDatasource storageDs = DrawingStorageDatasourceImpl(
    storage: FirebaseStorage.instance,
  );

  final GalleryRepository galleryRepository = GalleryRepositoryImpl(
    firestoreDs: firestoreDs,
    storageDs: storageDs,
  );

  // DarawingEditor Repository
  final DrawingEditorFirestoreDatasource dEfirestore =
      DrawingEditorFirestoreDatasourceImpl(
        firestore: FirebaseFirestore.instance,
      );
  final DrawingEditorStorageDatasource dEStorage =
      DrawingEditorStorageDatasourceImpl(storage: FirebaseStorage.instance);

  final ImagePickerDatasource imagePickerDs = ImagePickerDatasourceImpl(
    picker: ImagePicker(),
  );

  final ImageGallerySaverDatasource imageGallerySaverDatasource =
      ImageGallerySaverDatasourceImpl();

  final DrawingEditorRepository drawingEditorRepository =
      DrawingEditorRepositoryImpl(
        imageGallerySaverDatasource: imageGallerySaverDatasource,
        imagePickerDs: imagePickerDs,
        dEFirestoreDs: dEfirestore,
        dEStorageDs: dEStorage,
      );

  final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  final LocalNotificationDatasource notificationDatasource =
      LocalNotificationDatasource(plugin: notificationsPlugin);

  final notificationRepository = NotificationRepositoryImpl(
    datasource: notificationDatasource,
  );

  final initNotifications = InitNotifications(
    repository: notificationRepository,
  );
  await initNotifications();

  runApp(
    DrawingsApp(
      notificationRepository: notificationRepository,
      drawingEditorRepository: drawingEditorRepository,
      galleryRepository: galleryRepository,
      router: router,
      notifier: appRouterNotifier,
      authRepository: authRepository,
      authBloc: authBloc,
    ),
  );
}
