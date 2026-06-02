// import 'dart:async';
// import '../../domain/entity/notification_message.dart';
// import '../../domain/repository/notification_repository.dart';
// import '../datasource/firebase_notification_datasource.dart';
// import '../model/notification_message_model.dart';
//
// class NotificationRepositoryImpl implements NotificationRepository {
//   final FirebaseNotificationDatasource _dataSource;
//
//   NotificationRepositoryImpl(this._dataSource);
//
//   @override
//   Future<void> initialize() async {
//     await _dataSource.initialize();
//   }
//
//   @override
//   Future<void> showLocalNotification(NotificationMessage message) async {
//     final messageModel = message is NotificationMessageModel
//         ? message
//         : NotificationMessageModel(
//       title: message.title,
//       body: message.body,
//       data: message.data,
//       imageUrl: message.imageUrl,
//     );
//
//     await _dataSource.showLocalNotification(messageModel);
//   }
//
//   @override
//   Stream<NotificationMessage> get notificationStream =>
//       _dataSource.notificationStream;
//
//   @override
//   Stream<NotificationMessage> get notificationTapStream =>
//       _dataSource.notificationTapStream;
//
//   @override
//   Future<String?> getFcmToken() async {
//     return await _dataSource.getFcmToken();
//   }
//
//   @override
//   Future<void> subscribeToTopic(String topic) async {
//     await _dataSource.subscribeToTopic(topic);
//   }
//
//   @override
//   Future<void> unsubscribeFromTopic(String topic) async {
//     await _dataSource.unsubscribeFromTopic(topic);
//   }
// }

import '../../../../core/services/notification_service.dart';
import '../../domain/repository/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationService notificationService;

  NotificationRepositoryImpl(this.notificationService);

  @override
  Future<void> initializeNotifications(Function(String?, Map<String, dynamic>?) onNotificationTap) {
    return notificationService.initialize();
  }

  @override
  Future<String?> getToken() {
    return notificationService.getToken();
  }

  @override
  Future<void> subscribeToTopic(String topic) {
    return notificationService.subscribeToTopic(topic);
  }

  @override
  Future<void> unsubscribeFromTopic(String topic) {
    return notificationService.unsubscribeFromTopic(topic);
  }
}