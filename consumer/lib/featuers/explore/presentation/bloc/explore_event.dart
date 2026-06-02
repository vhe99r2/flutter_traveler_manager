part of 'explore_bloc.dart';

@immutable
sealed class ExploreEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchCurrentLocationEvent extends ExploreEvent {}

class AddMarkerEvent extends ExploreEvent {
  final List<NearByLocationData> markerLatLng;
  AddMarkerEvent(this.markerLatLng);
}
class AddMarkerBoundEvent extends ExploreEvent {
  final List<TmoSiteNearByItems> markerLatLng;
  final LatLng currentLatLng;
  final bool isSearch;
  AddMarkerBoundEvent(this.markerLatLng, this.currentLatLng, this.isSearch);
}

class AddMarkerTapEvent extends ExploreEvent {
  final Marker marker;
  AddMarkerTapEvent(this.marker);
}

class AddMarkerListEvent extends ExploreEvent {
  final List<Marker> markerList;
  AddMarkerListEvent(this.markerList);
}

class UpdatePaymentStatusEvent extends ExploreEvent {
  final int siteId;
  UpdatePaymentStatusEvent(this.siteId);
}

class GetNearBySitesEvent extends ExploreEvent {
  final NearBySitesParams nearBySitesParams;
  final bool isSearchClear;
  GetNearBySitesEvent(this.nearBySitesParams, this.isSearchClear);
}

class LoadMoreNearBySitesEvent extends ExploreEvent {
  final NearBySitesParams nearBySitesParams;
  LoadMoreNearBySitesEvent(this.nearBySitesParams);
}

class GetInviteTmoEmailEvent extends ExploreEvent {
  final InviteTmoEmailParams inviteTmoEmailParams;

  GetInviteTmoEmailEvent(this.inviteTmoEmailParams);
}

class GeneratePaymentIntentEvent extends ExploreEvent {
  final GeneratePaymentIntentParams params;
  GeneratePaymentIntentEvent(this.params);
}
class GetInviteTmoQrEvent extends ExploreEvent {
  final InviteTmoQrParams inviteTmoQrParams;

  GetInviteTmoQrEvent(this.inviteTmoQrParams);
}

class SearchSitesByPhotoAlbumNameEvent extends ExploreEvent {
  final SearchByPhotoAlbumNameParams searchKey;
  SearchSitesByPhotoAlbumNameEvent(this.searchKey);
}

class RefreshExploreDataEvent extends ExploreEvent {}
class TabChangeEvent extends ExploreEvent {}
class GetDefaultLocation extends ExploreEvent {}
class RefreshExploreAfterDistanceChangeEvent extends ExploreEvent {}
class ExploreCheckUserLoginEvent extends ExploreEvent {}
class CheckPaymentStatusEvent extends ExploreEvent {
  final CheckPaymentStatusParams params;
  final TmoSiteNearByItems item;
  CheckPaymentStatusEvent(this.params, this.item);
}

// class StartRegionalNotificationService extends ExploreEvent {
//   final Position initialPosition;
//
//   const StartRegionalNotificationService(this.initialPosition);
// }
//
// class StopRegionalNotificationService extends ExploreEvent {}
//


class GetSitePreviewByDeeplinkEvent extends ExploreEvent {
  final String siteId;
  final String ticketId;
  final String source;
  final String userType;
  GetSitePreviewByDeeplinkEvent({required this.siteId, required this.ticketId, required this.source,required this.userType});
}

