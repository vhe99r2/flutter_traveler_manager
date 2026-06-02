import 'package:equatable/equatable.dart';


abstract class NotificationEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class InitializeNotificationsEvent extends NotificationEvent {
  final Function(String?, Map<String, dynamic>?) onNotificationTap;

  InitializeNotificationsEvent(this.onNotificationTap);

  @override
  List<Object?> get props => [onNotificationTap];
}

class GetTokenEvent extends NotificationEvent {}

class SubscribeToTopicEvent extends NotificationEvent {
  final String topic;

  SubscribeToTopicEvent(this.topic);

  @override
  List<Object?> get props => [topic];
}