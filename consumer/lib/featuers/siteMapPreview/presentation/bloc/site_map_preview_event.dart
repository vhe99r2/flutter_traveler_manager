part of 'site_map_preview_bloc.dart';

@immutable
sealed class SiteMapPreviewEvent {}
class FetchCurrentLocationEvent extends SiteMapPreviewEvent {
}

class AddMarkerBoundEvent extends SiteMapPreviewEvent{
   final List<LatLng> markerLatLng;
   final LatLng currentLatLng;
   final bool isSearch;
   AddMarkerBoundEvent(this.markerLatLng,this.currentLatLng,this.isSearch);
}

class AddMarkerTapEvent extends SiteMapPreviewEvent{
   final Marker marker;
   AddMarkerTapEvent(this.marker);
}
class GetNearBySitesEvent extends SiteMapPreviewEvent{
   final NearBySitesParams nearBySitesParams;
   final bool isSearchClear;
   GetNearBySitesEvent(this.nearBySitesParams,this.isSearchClear);
}

class SearchSitesByPhotoAlbumNameEvent extends SiteMapPreviewEvent{
   final String searchKey;
   SearchSitesByPhotoAlbumNameEvent(this.searchKey);
}

class GetShortestRouteEvent extends SiteMapPreviewEvent {
   final List<LatLng> waypoints;
   GetShortestRouteEvent(this.waypoints);
}

class CheckUserLoginEvent extends SiteMapPreviewEvent {

   CheckUserLoginEvent();
}

// In site_map_preview_event.dart
class LoadSiteFromDeepLinkEvent extends SiteMapPreviewEvent {
   final String siteId;
   final String ticketId; // Add ticketId field with default empty string

   LoadSiteFromDeepLinkEvent({required this.siteId,required this.ticketId});
}
