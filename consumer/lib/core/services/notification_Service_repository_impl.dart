//
// import 'dart:async';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'notification_service.dart';
//
// class FirebaseNotificationServiceImpl implements NotificationService {
//   final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//
//   static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
//     'high_importance_channel', // id
//     'High Importance Notifications', // title
//     description: 'This channel is used for important notifications.', // description
//     importance: Importance.high,
//   );
//
//   @override
//   Future<void> initialize() async {
//     // Request permission
//     await _firebaseMessaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//
//     // Initialize local notifications
//     const AndroidInitializationSettings initializationSettingsAndroid =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     const DarwinInitializationSettings initializationSettingsIOS =
//     DarwinInitializationSettings(
//       requestSoundPermission: true,
//       requestBadgePermission: true,
//       requestAlertPermission: true,
//     );
//
//     const InitializationSettings initializationSettings = InitializationSettings(
//       android: initializationSettingsAndroid,
//       iOS: initializationSettingsIOS,
//     );
//
//     await _flutterLocalNotificationsPlugin.initialize(initializationSettings);
//
//     // Create notification channel for Android
//     await _flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(_channel);
//
//     // Set FCM foreground notification presentation options
//     await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//   }
//
//   @override
//   Future<void> showNotification(String title, String body, Map<String, dynamic>? payload) async {
//     final androidPlatformChannelSpecifics = AndroidNotificationDetails(
//       _channel.id,
//       _channel.name,
//       channelDescription: _channel.description,
//       importance: Importance.max,
//       priority: Priority.high,
//     );
//
//     final iOSPlatformChannelSpecifics = const DarwinNotificationDetails();
//
//     final platformChannelSpecifics = NotificationDetails(
//       android: androidPlatformChannelSpecifics,
//       iOS: iOSPlatformChannelSpecifics,
//     );
//
//     final payloadStr = payload != null ? payload.toString() : null;
//
//     await _flutterLocalNotificationsPlugin.show(
//       DateTime.now().millisecond, // Use timestamp as notification id
//       title,
//       body,
//       platformChannelSpecifics,
//       payload: payloadStr,
//     );
//   }
//
//   @override
//   Stream<RemoteMessage> get onMessageStream => FirebaseMessaging.onMessage;
//
//   @override
//   Stream<RemoteMessage> get onMessageOpenedAppStream =>
//       FirebaseMessaging.onMessageOpenedApp;
//
//   @override
//   Future<String?> getToken() async {
//     return await _firebaseMessaging.getToken();
//   }
//
//   @override
//   Future<void> subscribeToTopic(String topic) async {
//     await _firebaseMessaging.subscribeToTopic(topic);
//   }
//
//   @override
//   Future<void> unsubscribeFromTopic(String topic) async {
//     await _firebaseMessaging.unsubscribeFromTopic(topic);
//   }
// }
