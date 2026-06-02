import 'package:equatable/equatable.dart';

abstract class NotificationState extends Equatable {
  @override
  List<Object?> get props => [];
}

class NotificationInitial extends NotificationState {}

class NotificationLoading extends NotificationState {}

class NotificationInitialized extends NotificationState {}

class TokenLoaded extends NotificationState {
  final String? token;

  TokenLoaded(this.token);

  @override
  List<Object?> get props => [token];
}

class TopicSubscribed extends NotificationState {
  final String topic;

  TopicSubscribed(this.topic);

  @override
  List<Object?> get props => [topic];
}

class NotificationError extends NotificationState {
  final String message;

  NotificationError(this.message);

  @override
  List<Object?> get props => [message];
}