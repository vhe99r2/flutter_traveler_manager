import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/data/models/site_message/site_edit_image_details_dataItems.dart';

abstract class SiteEditImageDetailsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SiteEditImageDetailsPopupInitial extends SiteEditImageDetailsState {}

class SiteEditImageDetailsPopupLoading extends SiteEditImageDetailsState {}

class SiteEditImageDetailsPopupSuccess extends SiteEditImageDetailsState {}
class VideoPlayPauseSuccess extends SiteEditImageDetailsState {}

class SiteEditImageDetailsPopupFailure extends SiteEditImageDetailsState {
  final Failure failure;

  SiteEditImageDetailsPopupFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class SiteEditImageDetailsUpdateDataSuccess extends SiteEditImageDetailsState {}

class SiteEditImageDetailsDeletePhotoDataSuccess
    extends SiteEditImageDetailsState {}

class GetSiteEditImageDetailsDataSuccess extends SiteEditImageDetailsState {
  final SiteEditImageDetailsDataItems siteEditImageDetailsDataItems;
  GetSiteEditImageDetailsDataSuccess(this.siteEditImageDetailsDataItems);
  @override
  List<Object?> get props => [siteEditImageDetailsDataItems];
}

class GetCurrentLocationState extends SiteEditImageDetailsState {
  final LatLng currentLatlng;
  GetCurrentLocationState(this.currentLatlng);
  @override
  List<Object> get props => [currentLatlng];
}

class GetSelectedLocationState extends SiteEditImageDetailsState {
  final LatLng selectedtLatlng;
  GetSelectedLocationState(this.selectedtLatlng);
  @override
  List<Object> get props => [selectedtLatlng];
}
