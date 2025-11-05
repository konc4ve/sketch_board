import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationDatasource {
  final FlutterLocalNotificationsPlugin _plugin;

  LocalNotificationDatasource({required FlutterLocalNotificationsPlugin plugin})
    : _plugin = plugin;

  Future<void> init() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const settings = InitializationSettings(android: androidSettings);

    await _plugin.initialize(settings);

    const channel = AndroidNotificationChannel(
      'instant_notification_channel_id',
      'Instant Notifications',
      description: 'Instant Notifications channel',
      importance: Importance.max,
    );

    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await android?.createNotificationChannel(channel);
  }

  Future<bool> requestPermission() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final result = await android?.requestNotificationsPermission();
    return result ?? false;
  }

  Future<void> show({
    required int id,
    required String title,
    required String body,
  }) async {
    await _plugin.show(
      id,
      title,
      body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'instant_notification_channel_id',
          'Instant Notifications',
          channelDescription: 'Instant Notifications channel',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
    );
  }
}
