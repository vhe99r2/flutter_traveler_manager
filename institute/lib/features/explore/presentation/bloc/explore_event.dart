part of 'explore_bloc.dart';

@immutable
sealed class ExploreEvent {}
class FetchCurrentLocationEvent extends ExploreEvent {

}
class AddMarkerBoundEvent extends ExploreEvent{
   final List<TmoSiteNearByItems> markerLatLng;
   final LatLng currentLatLng;
   final bool isSearch;
   AddMarkerBoundEvent(this.markerLatLng,this.currentLatLng,this.isSearch);
}

class CheckAccessPlanEvent extends ExploreEvent {
   CheckAccessPlanEvent();
}
class AddMarkerTapEvent extends ExploreEvent{
   final Marker marker;
   AddMarkerTapEvent(this.marker);
}
class GetNearBySitesEvent extends ExploreEvent{
   final NearBySitesParams nearBySitesParams;
   final bool isSearchClear;
   GetNearBySitesEvent(this.nearBySitesParams,this.isSearchClear);
}

class SearchSitesByPhotoAlbumNameEvent extends ExploreEvent{
   final SearchByPhotoAlbumNameParams searchKey;
   SearchSitesByPhotoAlbumNameEvent(this.searchKey);
}

class GetShortestRouteEvent extends ExploreEvent {
   final List<LatLng> waypoints;
   GetShortestRouteEvent(this.waypoints);
}

class ExploreCheckUserLoginEvent extends ExploreEvent {
   ExploreCheckUserLoginEvent();
}

class TabChangeEvent extends ExploreEvent {
   TabChangeEvent();
}