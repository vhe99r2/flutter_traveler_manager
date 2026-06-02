// import '../../domain/entity/notification_message.dart';
//
// abstract class NotificationRepository {
//   Future<void> initialize();
//   Future<void> showLocalNotification(NotificationMessage message);
//   Stream<NotificationMessage> get notificationStream;
//   Stream<NotificationMessage> get notificationTapStream;
//   Future<String?> getFcmToken();
//   Future<void> subscribeToTopic(String topic);
//   Future<void> unsubscribeFromTopic(String topic);
// }


abstract class NotificationRepository {
  Future<void> initializeNotifications(Function(String?, Map<String, dynamic>?) onNotificationTap);
  Future<String?> getToken();
  Future<void> subscribeToTopic(String topic);
  Future<void> unsubscribeFromTopic(String topic);
}