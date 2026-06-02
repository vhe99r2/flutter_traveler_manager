import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../../../core/services/notification_service.dart';
import '../model/notification_message_model.dart';
// import '../models/notification_message_model.dart';

class FirebaseNotificationDatasource {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  final _notificationStreamController =
  StreamController<NotificationMessageModel>.broadcast();
  final _notificationTapStreamController =
  StreamController<NotificationMessageModel>.broadcast();

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description: 'This channel is used for important notifications.', // description
    importance: Importance.high,
  );

  Stream<NotificationMessageModel> get notificationStream =>
      _notificationStreamController.stream;

  Stream<NotificationMessageModel> get notificationTapStream =>
      _notificationTapStreamController.stream;

  Future<void> initialize() async {
    // Request permission
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Initialize local notifications
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
    DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        _handleNotificationTap(response);
      },
    );

    // Create notification channel for Android
    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    // Set FCM foreground notification presentation options
    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Listen for FCM messages
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      final notificationModel =
      NotificationMessageModel.fromRemoteMessage(message);
      _notificationTapStreamController.add(notificationModel);
    });
  }

  void _handleForegroundMessage(RemoteMessage message) {
    final notificationModel =
    NotificationMessageModel.fromRemoteMessage(message);

    _notificationStreamController.add(notificationModel);

    showLocalNotification(notificationModel);
  }

  void _handleNotificationTap(NotificationResponse response) {
    if (response.payload != null) {
      try {
        // Attempt to parse the payload as JSON
        final payloadData = response.payload!;
        // You might need to adjust this depending on how you've structured your payload
        // This is a simplified example
        final notificationModel = NotificationMessageModel(
          title: 'Notification',
          body: 'Tapped',
          data: {'payload': payloadData},
        );

        _notificationTapStreamController.add(notificationModel);
      } catch (e) {
        print('Error parsing notification payload: $e');
      }
    }
  }

  Future<void> showLocalNotification(NotificationMessageModel message) async {
    final androidPlatformChannelSpecifics = AndroidNotificationDetails(
      _channel.id,
      _channel.name,
      channelDescription: _channel.description,
      importance: Importance.max,
      priority: Priority.high,
    //   styleInformation: message.imageUrl != null
    //       ? BigPictureStyleInformation(
    //     NetworkImage(message.imageUrl!),
    //     hideExpandedLargeIcon: true,
    //   )
    //       : null,
    );

    final iOSPlatformChannelSpecifics = message.imageUrl != null
        ? DarwinNotificationDetails(
      attachments: [DarwinNotificationAttachment(message.imageUrl!)],
    )
        : const DarwinNotificationDetails();

    final platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );

    final payload = message.data != null ? message.data.toString() : null;

    await _flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecond, // Use timestamp as notification id
      message.title,
      message.body,
      platformChannelSpecifics,
      payload: payload,
    );
  }

  Future<String?> getFcmToken() async {
    return await _firebaseMessaging.getToken();
  }

  Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    await _firebaseMessaging.unsubscribeFromTopic(topic);
  }

  void dispose() {
    _notificationStreamController.close();
    _notificationTapStreamController.close();
  }
}