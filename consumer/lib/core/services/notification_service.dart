// import 'dart:convert';
//
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
//
// class NotificationService {
//   final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//
//   /// Callback when a notification is tapped
//   final Function(String? route, Map<String, dynamic>? data) onNotificationTap;
//
//   NotificationService({required this.onNotificationTap});
//
//   Future<void> initialize() async {
//     // Request notification permissions
//     print('Initializing notifications service');
//     await _firebaseMessaging.requestPermission(
//       alert: true,
//       announcement: false,
//       badge: true,
//       carPlay: false,
//       criticalAlert: false,
//       provisional: false,
//       sound: true,
//     );
//
//     // Initialize Android settings
//     const AndroidInitializationSettings initializationSettingsAndroid =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     // Initialize iOS settings (no onDidReceiveLocalNotification)
//     const DarwinInitializationSettings initializationSettingsIOS =
//     DarwinInitializationSettings(
//       requestSoundPermission: true,
//       requestBadgePermission: true,
//       requestAlertPermission: true,
//     );
//
//     final InitializationSettings initializationSettings = InitializationSettings(
//       android: initializationSettingsAndroid,
//       iOS: initializationSettingsIOS,
//     );
//
//     // Initialize the plugin
//     await _flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse response) {
//         if (response.payload != null) {
//           final payloadMap = json.decode(response.payload!);
//           onNotificationTap(payloadMap['route'], payloadMap);
//         }
//       },
//     );
//
//     // Set up Android notification channels
//     await _setupNotificationChannels();
//
//     // Foreground message listener
//     FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
//
//     // App opened from background by notification
//     FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationClick);
//
//     // App opened from terminated state
//     await _handleInitialMessage();
//
//     // Background message handler
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//
//     // Print FCM token
//     String? token = await _firebaseMessaging.getToken();
//     debugPrint('FCM Token: $token');
//   }
//
//   Future<void> _setupNotificationChannels() async {
//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'high_importance_channel',
//       'High Importance Notifications',
//       description: 'This channel is used for important notifications.',
//       importance: Importance.high,
//     );
//
//     await _flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);
//   }
//
//   void _handleForegroundMessage(RemoteMessage message) {
//     debugPrint('Foreground message received: ${message.data}');
//     _showLocalNotification(message);
//   }
//
//   void _handleNotificationClick(RemoteMessage message) {
//     debugPrint('Notification clicked: ${message.data}');
//     final route = message.data['route'];
//     onNotificationTap(route, message.data);
//   }
//
//   Future<void> _handleInitialMessage() async {
//     RemoteMessage? initialMessage = await _firebaseMessaging.getInitialMessage();
//
//     if (initialMessage != null) {
//       debugPrint('App opened from terminated state via notification: ${initialMessage.data}');
//       final route = initialMessage.data['route'];
//       onNotificationTap(route, initialMessage.data);
//     }
//   }
//
//   void _showLocalNotification(RemoteMessage message) {
//     RemoteNotification? notification = message.notification;
//     AndroidNotification? android = message.notification?.android;
//
//     if (notification != null) {
//       _flutterLocalNotificationsPlugin.show(
//         notification.hashCode,
//         notification.title,
//         notification.body,
//         NotificationDetails(
//           android: AndroidNotificationDetails(
//             'high_importance_channel',
//             'High Importance Notifications',
//             icon: android?.smallIcon ?? '@mipmap/ic_launcher',
//             importance: Importance.high,
//             priority: Priority.high,
//           ),
//           iOS: const DarwinNotificationDetails(
//             presentAlert: true,
//             presentBadge: true,
//             presentSound: true,
//           ),
//         ),
//         payload: json.encode(message.data),
//       );
//     }
//   }
//
//   /// Retrieve current FCM token
//   Future<String?> getToken() async {
//     return await _firebaseMessaging.getToken();
//   }
//
//   /// Subscribe to an FCM topic
//   Future<void> subscribeToTopic(String topic) async {
//     await _firebaseMessaging.subscribeToTopic(topic);
//   }
//
//   /// Unsubscribe from an FCM topic
//   Future<void> unsubscribeFromTopic(String topic) async {
//     await _firebaseMessaging.unsubscribeFromTopic(topic);
//   }
// }
//
// /// Top-level function for background message handling
// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   debugPrint("Handling a background message: ${message.messageId}");
// }


import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';

import '../../featuers/dashboard/presentation/bloc/bottom_navigation_bloc.dart';

/// Top-level function for background message handling
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Initialize Firebase if needed when app is terminated
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp();
  }
  debugPrint("Handling a background message: ${message.messageId}");
}

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  /// Callback when a notification is tapped
  final Function(String? route, Map<String, dynamic>? data) onNotificationTap;

  NotificationService({required this.onNotificationTap});

  Future<void> initialize() async {
    // Request notification permissions
    print('Initializing notifications service');
    await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

// Request iOS notification permissions
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
  alert: true,
  badge: true,
  sound: true,
  );

    // Initialize Android settings
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    // Initialize iOS settings (no onDidReceiveLocalNotification)
    const DarwinInitializationSettings initializationSettingsIOS =
    DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );

    final InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        try {
          if (response.payload != null) {
            final payloadMap = json.decode(response.payload!);
            onNotificationTap(payloadMap['route'], payloadMap);
          }
        } catch (e) {
          debugPrint('Error parsing notification payload: $e');
        }
      },
    );
    // Initialize the plugin
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        if (response.payload != null) {
          final payloadMap = json.decode(response.payload!);
          onNotificationTap(payloadMap['route'], payloadMap);
        }
      },
    );

    // Set up Android notification channels
    await _setupNotificationChannels();

    // Enable Firebase auto initialization
    await _firebaseMessaging.setAutoInitEnabled(true);

    // Foreground message listener
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // App opened from background by notification
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationClick);

    // App opened from terminated state
    await _handleInitialMessage();

    // Background message handler
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // Print FCM token
    String? token = await _firebaseMessaging.getToken();
    debugPrint('FCM Token: $token');
  }

  Future<void> _setupNotificationChannels() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.high,
    );

    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  void _handleForegroundMessage(RemoteMessage message) {
    debugPrint('Foreground message received: ${message.data}');
    debugPrint('Foreground message notification: ${message.notification}');
    GetIt.instance.get<BottomNavigationBloc>().add(UpdateNotificationCountFcmEvent(1));
    _showLocalNotification(message);
  }

  void _handleNotificationClick(RemoteMessage message) {
    debugPrint('Notification clicked: ${message.data}');
    final route = message.data['route'];
    onNotificationTap(route, message.data);
  }

  Future<void> _handleInitialMessage() async {
    RemoteMessage? initialMessage = await _firebaseMessaging.getInitialMessage();

    if (initialMessage != null) {
      debugPrint('App opened from terminated state via notification: ${initialMessage.data}');
          final data = initialMessage.data['data'];
      final siteId = data['siteId'][0];
      print('Site ID from initial message: $siteId');

      final route = initialMessage.data['route'];
      onNotificationTap(route, initialMessage.data);
    }
  }

  void _showLocalNotification(RemoteMessage message) {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    if (notification != null) {
      _flutterLocalNotificationsPlugin.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            icon: android?.smallIcon ?? '@mipmap/launcher_icon',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: json.encode(message.data),
      );
    }
  }

  /// Retrieve current FCM token
  Future<String?> getToken() async {
    return await _firebaseMessaging.getToken();
  }

  /// Subscribe to an FCM topic
  Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
  }

  /// Unsubscribe from an FCM topic
  Future<void> unsubscribeFromTopic(String topic) async {
    await _firebaseMessaging.unsubscribeFromTopic(topic);
  }
}