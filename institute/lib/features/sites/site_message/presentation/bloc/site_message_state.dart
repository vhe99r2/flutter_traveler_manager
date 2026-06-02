import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';

abstract class SiteMessageState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SiteMessagePopupInitial extends SiteMessageState {}

class SiteMessagePopupLoading extends SiteMessageState {}

class SiteMessagePopupSuccess extends SiteMessageState {}

class SiteMessagePopupFailure extends SiteMessageState {
  final Failure failure;

  SiteMessagePopupFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class CreatedSiteDataSuccess extends SiteMessageState {
  final TmoSiteDataItems? createdSiteDataItems;
  CreatedSiteDataSuccess(this.createdSiteDataItems);
  @override
  List<Object?> get props => [createdSiteDataItems];
}

class SiteMessageUpdateDataSuccess extends SiteMessageState {
  final TmoSiteDataItems? createdSiteDataItems;
  SiteMessageUpdateDataSuccess(this.createdSiteDataItems);
  @override
  List<Object?> get props => [createdSiteDataItems];
}

class SiteMessageDeletePhotoDataSuccess extends SiteMessageState {}

class GetSiteCreateDetailDataSuccess extends SiteMessageState {
  final CreateSiteParams siteCreateDataItems;
  GetSiteCreateDetailDataSuccess(this.siteCreateDataItems);
  @override
  List<Object?> get props => [siteCreateDataItems];
}


class GetCurrentLocationState extends SiteMessageState {
  final LatLng currentLatlng;
  GetCurrentLocationState(this.currentLatlng);
  @override
  List<Object> get props => [currentLatlng];
}