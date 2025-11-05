import 'package:sketch_board/core/notifications/domain/repositories/notification_repository.dart';

class InitNotifications {
  final NotificationRepository repository;
  InitNotifications({required this.repository});

  Future<void> call() => repository.init();
}
