import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._();

  static final _instance = NotificationService._();
  static NotificationService get instance => _instance;

  final _plugin = FlutterLocalNotificationsPlugin();
  var _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );

    if (Platform.isAndroid) {
      final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await androidPlugin?.createNotificationChannel(
        const AndroidNotificationChannel(
          'upload_channel',
          'Uploads',
          description: 'Upload completion notifications',
        ),
      );
      await androidPlugin?.createNotificationChannel(
        const AndroidNotificationChannel(
          'download_channel',
          'Downloads',
          description: 'Download completion notifications',
        ),
      );
    }
    _initialized = true;
  }

  Future<void> showUploadComplete(String fileName) async {
    await init();
    await _plugin.show(
      0,
      'Upload complete',
      fileName,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'upload_channel',
          'Uploads',
          channelDescription: 'Upload completion notifications',
        ),
      ),
    );
  }

  Future<void> showDownloadComplete(String fileName) async {
    await init();
    await _plugin.show(
      1,
      'Download complete',
      fileName,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'download_channel',
          'Downloads',
          channelDescription: 'Download completion notifications',
        ),
      ),
    );
  }
}
