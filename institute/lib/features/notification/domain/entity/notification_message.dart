import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationMessage {
  final String title;
  final String body;
  final Map<String, dynamic>? data;
  final String? imageUrl;

  const NotificationMessage({
    required this.title,
    required this.body,
    this.data,
    this.imageUrl,
  });
}