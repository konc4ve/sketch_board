import 'package:sketch_board/core/notifications/data/datasources/local_notifications_datasource.dart';
import 'package:sketch_board/core/notifications/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final LocalNotificationDatasource _datasource;

  NotificationRepositoryImpl({required LocalNotificationDatasource datasource})
    : _datasource = datasource;

  @override
  Future<void> init() => _datasource.init();

  @override
  Future<bool> requestNotificationPermission() =>
      _datasource.requestPermission();

  @override
  Future<void> showInstantNotification({
    required int id,
    required String title,
    required String body,
  }) => _datasource.show(id: id, title: title, body: body);
}
