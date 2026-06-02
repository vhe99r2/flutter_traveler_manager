part of 'site_map_preview_bloc.dart';

sealed class SiteMapPreviewState {}

final class SiteMapPreviewInitial extends SiteMapPreviewState {}

class LoadingState extends SiteMapPreviewState {
  @override
  List<Object> get props => [];
}

class FetchCurrentLocationState extends SiteMapPreviewState {
  final Position currentPosition;
  FetchCurrentLocationState(this.currentPosition);
  @override
  List<Object> get props => [currentPosition];
}

class GetNearBySitesSuccessState extends SiteMapPreviewState {
    final  List<TmoSiteNearByItems> nearbyLocation;
    GetNearBySitesSuccessState(this.nearbyLocation);
  @override
  List<Object> get props => [nearbyLocation];
}

class GetSearchSitesSuccessState extends SiteMapPreviewState {
  final  List<TmoSiteNearByItems> nearbyLocation;
  GetSearchSitesSuccessState(this.nearbyLocation);
  @override
  List<Object> get props => [nearbyLocation];
}

class AddMarkerLatLngBoundState extends SiteMapPreviewState{
  final LatLngBounds latLngBounds;
  AddMarkerLatLngBoundState(this.latLngBounds);
  @override
  List<Object> get props => [latLngBounds];
}

class DataFetchFail extends SiteMapPreviewState {
  final Failure failure;
  DataFetchFail(this.failure);
  @override
  List<Object> get props => [failure];
}

final class UserTokenSuccessState extends SiteMapPreviewState {
  final String token;
  UserTokenSuccessState(this.token);
}


class OnAddTapMarker extends SiteMapPreviewState {
  final Marker marker;
  OnAddTapMarker(this.marker);
}

class OnTapMarker extends SiteMapPreviewState {
  final NearByLocationData? data;
  OnTapMarker(this.data);
}

class RouteInitial extends SiteMapPreviewState {}
class RouteLoading extends SiteMapPreviewState {}
class RouteLoaded extends SiteMapPreviewState {
  final String shortestRoute;
  RouteLoaded(this.shortestRoute);
}
class RouteError extends SiteMapPreviewState {
  final String message;
  RouteError(this.message);
}

// In site_map_preview_state.dart
class LoadingSiteFromDeepLinkState extends SiteMapPreviewState {
  final String siteId;
  LoadingSiteFromDeepLinkState(this.siteId);
}
class SitePreviewLoadedState extends SiteMapPreviewState {
  final TmoSiteNearByItems data;

  SitePreviewLoadedState(this.data);
}

class SitePreviewErrorState extends SiteMapPreviewState {
  final Failure failure;

  SitePreviewErrorState(this.failure);
}