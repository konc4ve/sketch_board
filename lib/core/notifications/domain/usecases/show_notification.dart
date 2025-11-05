import 'package:sketch_board/core/notifications/domain/repositories/notification_repository.dart';

class ShowNotification {
  final NotificationRepository repository;
  ShowNotification({required this.repository});

  Future<void> call(int id, String title, String body) =>
      repository.showInstantNotification(id: id, title: title, body: body);
}
