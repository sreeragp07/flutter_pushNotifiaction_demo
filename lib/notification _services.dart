import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  static final _notifications = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const settings = InitializationSettings(android: androidSettings);

    await _notifications.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (response) {
        debugPrint("Notification tapped");
      },
    );
  }

  static Future<void> show({
    required String title,
    required String body,
  }) async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'default_channel',
        'Default',
        importance: Importance.max,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      ),
    );

    await _notifications.show(
      id: 0,
      title: title,
      body: body,
      notificationDetails: details,
    );
  }
}

class NotificationServices {
  Future<void> inIt() async {
    final firebaseMessaging = FirebaseMessaging.instance;

    // request permission
    await firebaseMessaging.requestPermission();

    // get device token
    String? token = await firebaseMessaging.getToken();
    debugPrint("=========== Device Token : $token ===============");

    // foreground notification
    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;

      if (notification != null) {
        LocalNotificationService.show(
          title: notification.title ?? '',
          body: notification.body ?? '',
        );
      }

      debugPrint(
        "=============================================${message.notification?.title}===============================================",
      );
    });

    // user tap on notification
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      debugPrint(
        "=======================================Notification clicked================================================",
      );
    });
  }
}
