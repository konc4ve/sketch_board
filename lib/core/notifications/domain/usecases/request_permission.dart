import 'package:sketch_board/core/notifications/domain/repositories/notification_repository.dart';

class RequestPermission {
  final NotificationRepository repository;
  RequestPermission({required this.repository});

  Future<bool> call() => repository.requestNotificationPermission();
}