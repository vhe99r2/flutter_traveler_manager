part of 'notification_list_bloc.dart';

@immutable
sealed class NotificationListState {}

final class NotificationListInitial extends NotificationListState {}
final class NotificationListLoading extends NotificationListState {
}

final class GetNitificationListSuccess extends NotificationListState {
  final List<NotificationListData> response;
  GetNitificationListSuccess(this.response);
}



class NotificationCheckPaymentStatusState extends NotificationListState {
  final TicketInviteResponse response;
  final TmoSiteNearByItems item;
  NotificationCheckPaymentStatusState(this.response, this.item);
}


class NotificationSitePreviewByDeeplinkState extends NotificationListState {
  final TmoSiteNearByItems site;
  NotificationSitePreviewByDeeplinkState(this.site);
  @override
  List<Object> get props => [site];
}


class NoticationFetchCurrentLocationState extends NotificationListState {
  final Position currentPosition;
  NoticationFetchCurrentLocationState(this.currentPosition);
  @override
  List<Object> get props => [currentPosition];
}

class NotificationFreeSiteState extends NotificationListState {
  final TmoSiteNearByItems item;
  NotificationFreeSiteState(this.item);

  @override
  List<Object> get props => [item];
}
class NotificationGetDefaultLocationSuccessState extends NotificationListState {
  final DefaultLocationData response;
  NotificationGetDefaultLocationSuccessState(this.response);
}

final class GetNitificationListFail extends NotificationListState {
  final Failure failure;
  GetNitificationListFail(this.failure);
  @override
  List<Object> get props => [failure];
}
