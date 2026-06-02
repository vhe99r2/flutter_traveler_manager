
import 'package:firebase_messaging/firebase_messaging.dart';
import '../../domain/entity/notification_message.dart';
import '../datasource/firebase_notification_datasource.dart';

class NotificationMessageModel extends NotificationMessage {
  const NotificationMessageModel({
    required String title,
    required String body,
    Map<String, dynamic>? data,
    String? imageUrl,
  }) : super(
    title: title,
    body: body,
    data: data,
    imageUrl: imageUrl,
  );

  factory NotificationMessageModel.fromRemoteMessage(RemoteMessage message) {
    return NotificationMessageModel(
      title: message.notification?.title ?? 'New Message',
      body: message.notification?.body ?? '',
      data: message.data,
      imageUrl: message.notification?.android?.imageUrl ??
          message.notification?.apple?.imageUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': body,
      'data': data,
      'imageUrl': imageUrl,
    };
  }

  static NotificationMessageModel fromJson(Map<String, dynamic> json) {
    return NotificationMessageModel(
      title: json['title'] as String,
      body: json['body'] as String,
      data: json['data'] as Map<String, dynamic>?,
      imageUrl: json['imageUrl'] as String?,
    );
  }
}