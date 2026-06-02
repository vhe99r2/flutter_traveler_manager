part of 'notification_list_bloc.dart';

@immutable
sealed class NotificationListEvent {}

class GetNotificationListEvent
    extends NotificationListEvent {
  GetNotificationListEvent();
}

class NotificationSiteDeeplinkEvent
    extends NotificationListEvent { 
  final String siteId;
  NotificationSiteDeeplinkEvent({required this.siteId});
}

class CheckPaymentStatusOfSiteListEvent
    extends NotificationListEvent {
        final CheckPaymentStatusParams params;
  final TmoSiteNearByItems item;
  CheckPaymentStatusOfSiteListEvent(this.params, this.item);
}


class NotificationGetDefaultLocation extends NotificationListEvent {}
class NotificationFetchCurrentLocationEvent extends NotificationListEvent {}