part of 'explore_bloc.dart';

@immutable
sealed class ExploreState {}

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
  final  List<TmoSiteNearByItems> nearbyLocation;
  GetNearBySitesSuccessState(this.nearbyLocation);
  @override
  List<Object> get props => [nearbyLocation];
}


final class CheckAccessPlanSiteSuccess extends ExploreState {
  final bool isActive;
   CheckAccessPlanSiteSuccess(this.isActive);
}
class GetSearchSitesSuccessState extends ExploreState {
  final  List<TmoSiteNearByItems> nearbyLocation;
  GetSearchSitesSuccessState(this.nearbyLocation);
  @override
  List<Object> get props => [nearbyLocation];
}

class AddMarkerLatLngBoundState extends ExploreState{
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

final class UserTokenSuccessState extends ExploreState {
  final String token;
  UserTokenSuccessState(this.token);
}


class OnAddTapMarker extends ExploreState {
  final Marker marker;
  OnAddTapMarker(this.marker);
}
class OnTapMarker extends ExploreState {
  final NearByLocationData? data;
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
class UserTokenFailState extends ExploreState {
  final Failure failure;
  UserTokenFailState(this.failure);
}

class ExploreCheckUserLoginState extends ExploreState {

  ExploreCheckUserLoginState();
  @override
  List<Object> get props => [];
}

class TabChangeState extends ExploreState {
  TabChangeState();
  @override
  List<Object> get props => [];
}