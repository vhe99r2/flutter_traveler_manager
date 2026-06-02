import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecase/get_fcm_token_usecase.dart';
import '../../domain/usecase/initialize_notifications_usecase.dart';

import 'notification_event.dart';
import 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final InitializeNotifications initializeNotifications;
  final GetToken getToken;
  // final SubscribeToTopic subscribeToTopic;

  NotificationBloc({
    required this.initializeNotifications,
    required this.getToken,
    // required this.subscribeToTopic,
  }) : super(NotificationInitial()) {
    on<InitializeNotificationsEvent>(_onInitializeNotifications);
    on<GetTokenEvent>(_onGetToken);
    // on<SubscribeToTopicEvent>(_onSubscribeToTopic);
  }

  Future<void> _onInitializeNotifications(
      InitializeNotificationsEvent event,
      Emitter<NotificationState> emit,
      ) async {
    emit(NotificationLoading());
    final result = await initializeNotifications(event.onNotificationTap);
    result.fold(
          (failure) => emit(NotificationError('Failed to initialize notifications')),
          (_) => emit(NotificationInitialized()),
    );
  }

  Future<void> _onGetToken(
      GetTokenEvent event,
      Emitter<NotificationState> emit,
      ) async {
    emit(NotificationLoading());
    final result = await getToken();
    result.fold(
          (failure) => emit(NotificationError('Failed to get token')),
          (token) => emit(TokenLoaded(token)),
    );
  }

  // Future<void> _onSubscribeToTopic(
  //     SubscribeToTopicEvent event,
  //     Emitter<NotificationState> emit,
  //     ) async {
  //   emit(NotificationLoading());
  //   final result = await subscribeToTopic(event.topic);
  //   result.fold(
  //         (failure) => emit(NotificationError('Failed to subscribe to topic')),
  //         (_) => emit(TopicSubscribed(event.topic)),
  //   );
  // }
}
