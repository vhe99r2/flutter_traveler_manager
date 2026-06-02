part of 'explore_bloc.dart';

@immutable
sealed class ExploreState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class ExploreInitial extends ExploreState {}

class LoadingState extends ExploreState {
  @override
  List<Object> get props => [];
}

class FetchCurrentLocationState extends ExploreState {
  final Position currentPosition;
  FetchCurrentLocationState(this.currentPosition);
  @override
  List<Object> get props => [currentPosition];
}

class GetNearBySitesSuccessState extends ExploreState {
  final List<TmoSiteNearByItems> nearbyLocation;
  final Meta? meta;
  GetNearBySitesSuccessState(this.nearbyLocation, {this.meta});
  @override
  List<Object?> get props => [nearbyLocation, meta];
}

class PaginationLoadingState extends ExploreState {
  @override
  List<Object> get props => [];
}

class AddMarkerListState extends ExploreState {
  final List<Marker> markerList;
  AddMarkerListState(this.markerList);
  @override
  List<Object> get props => [markerList];
}

class GetDefaultLocationSuccessState extends ExploreState {
  final DefaultLocationData response;
  GetDefaultLocationSuccessState(this.response);
}

class UpdatePaymentStatusState extends ExploreState {
  final int siteId;
  UpdatePaymentStatusState(this.siteId);
  @override
  List<Object> get props => [siteId];
}

class GetSearchSitesSuccessState extends ExploreState {
  final List<TmoSiteNearByItems> nearbyLocation;
  GetSearchSitesSuccessState(this.nearbyLocation);
  @override
  List<Object> get props => [nearbyLocation];
}

class GetInviteTmoEmailState extends ExploreState {
  final InviteSiteContactResponse? inviteTmoEmailParams;
  GetInviteTmoEmailState(this.inviteTmoEmailParams);
}

class GetInviteTmoQrState extends ExploreState {
  final InviteTmoSiteQrResponse? inviteTmoQrParams;

  GetInviteTmoQrState(this.inviteTmoQrParams);
}


class GeneratePaymentIntentState extends ExploreState {
  final GeneratePaymentIntentResponse? generatePaymentIntentResponse;
  GeneratePaymentIntentState(this.generatePaymentIntentResponse);
}

class AddMarkerLatLngBoundState extends ExploreState {
  final LatLngBounds latLngBounds;
  AddMarkerLatLngBoundState(this.latLngBounds);
  @override
  List<Object> get props => [latLngBounds];
}

class DataFetchFail extends ExploreState {
  final Failure failure;
  DataFetchFail(this.failure);
  @override
  List<Object> get props => [failure];
}

class OnAddTapMarker extends ExploreState {
  final Marker marker;
  OnAddTapMarker(this.marker);
}

class OnTapMarker extends ExploreState {
  final TmoSiteNearByItems? data;
  OnTapMarker(this.data);
}

class RouteInitial extends ExploreState {}

class RouteLoading extends ExploreState {}

class RouteLoaded extends ExploreState {
  final String shortestRoute;
  RouteLoaded(this.shortestRoute);
}

class RouteError extends ExploreState {
  final String message;
  RouteError(this.message);
}
class CheckPaymentStatusState extends ExploreState {
  final TicketInviteResponse response;
  final TmoSiteNearByItems item;

  CheckPaymentStatusState(this.response, this.item);
}
class FreeSiteState extends ExploreState {
  final TmoSiteNearByItems item;

  FreeSiteState(this.item);

  @override
  List<Object> get props => [item];
}
// class RegionalNotificationServiceStarted extends ExploreState {}
//
// class RegionalNotificationServiceStopped extends ExploreState {}
//


class GetSitePreviewByDeeplinkState extends ExploreState {
  final TmoSiteNearByItems site;
  final int ticketId;
  GetSitePreviewByDeeplinkState(this.site,this.ticketId);
  @override
  List<Object> get props => [site];
}