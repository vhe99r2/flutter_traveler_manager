part of 'traveler_user_detail_bloc.dart';

@immutable
sealed class TravelerUserDetailState {}

final class TravelerUserDetailInitial extends TravelerUserDetailState {}

class TravelerDetailLoading extends TravelerUserDetailState {}

class TravelerUserDetailSuccessState extends TravelerUserDetailState {
  final TravelerUserDetailResponse response;
  TravelerUserDetailSuccessState({required this.response});
}

class TravelerSitePreviewByDeeplinkState extends TravelerUserDetailState {
  final TmoSiteNearByItems site;
  TravelerSitePreviewByDeeplinkState(this.site);
}

class TravelerCheckPaymentStatusState extends TravelerUserDetailState {
  final TicketInviteResponse response;
  final TmoSiteNearByItems item;
  TravelerCheckPaymentStatusState(this.response, this.item);
}

class TravelerFreeSiteState extends TravelerUserDetailState {
  final TmoSiteNearByItems item;
  TravelerFreeSiteState(this.item);
}

class TravelerGetDefaultLocationSuccessState extends TravelerUserDetailState {
  final DefaultLocationData response;
  TravelerGetDefaultLocationSuccessState(this.response);
}

class TravelerFetchCurrentLocationState extends TravelerUserDetailState {
  final Position currentPosition;
  TravelerFetchCurrentLocationState(this.currentPosition);
}

class TravelerUserDetailFailure extends TravelerUserDetailState {
  final Failure failure;
  TravelerUserDetailFailure(this.failure);
  @override
  List<Object?> get props => [failure];
}
