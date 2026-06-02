part of 'traveler_user_detail_bloc.dart';

@immutable
sealed class TravelerUserDetailEvent {}


class GetTravelerUserDetailEvent extends TravelerUserDetailEvent {
  final int userId;
  GetTravelerUserDetailEvent(this.userId);
  @override
  List<Object?> get props => [userId];
}

class TravelerSiteDeeplinkEvent
    extends TravelerUserDetailEvent {
  final String siteId;
  TravelerSiteDeeplinkEvent({required this.siteId});
}

class CheckPaymentStatusOfSiteListEvent
    extends TravelerUserDetailEvent {
  final CheckPaymentStatusParams params;
  final TmoSiteNearByItems item;
  CheckPaymentStatusOfSiteListEvent(this.params, this.item);
}


class TravelerGetDefaultLocation extends TravelerUserDetailEvent {}
class TravelerFetchCurrentLocationEvent extends TravelerUserDetailEvent {}