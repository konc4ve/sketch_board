abstract interface class NotificationRepository {
  Future<void> showInstantNotification({
    required int id,
    required String title,
    required String body,
  });
  Future<void> init();
  Future<bool> requestNotificationPermission();
}
