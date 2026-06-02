import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/check_name/CheckSiteNameResponse.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/language/language_response_data.dart';

import '../../data/models/region_level/region_level_data.dart';


abstract class SiteCreateState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SiteCreatePopupInitial extends SiteCreateState {}

class SiteCreatePopupLoading extends SiteCreateState {}

class SiteCreatePopupSuccess extends SiteCreateState {}

class SiteCreatePopupFailure extends SiteCreateState {
  final Failure failure;

  SiteCreatePopupFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class SiteCreateUpdateDataSuccess extends SiteCreateState {}

class GetCurrentLocationState extends SiteCreateState {
  final LatLng currentLatlng;
  GetCurrentLocationState(this.currentLatlng);
  @override
  List<Object> get props => [currentLatlng];
}

class GetSelectedLocationState extends SiteCreateState {
  final LatLng selectedtLatlng;
  GetSelectedLocationState(this.selectedtLatlng);
  @override
  List<Object> get props => [selectedtLatlng];
}

class SiteCreateDeletePhotoDataSuccess extends SiteCreateState {}

class GetSiteCreateDetailDataSuccess extends SiteCreateState {
  final CreateSiteParams siteCreateDataItems;
  GetSiteCreateDetailDataSuccess(this.siteCreateDataItems);
  @override
  List<Object?> get props => [siteCreateDataItems];
}

class GetSiteNameAvailableSuccess extends SiteCreateState {
  final CheckSiteNameResponse response;
  GetSiteNameAvailableSuccess(this.response);
  @override
  List<Object?> get props => [response];
}

class GetRegionLevelSuccess extends SiteCreateState {
  final RegionLevelData regionLevel;
  GetRegionLevelSuccess(this.regionLevel);
  @override
  List<Object?> get props => [regionLevel];
}

class GetLanguageResponseSuccess extends SiteCreateState {
  final LanguageResponseData languageResponseData;
  GetLanguageResponseSuccess(this.languageResponseData);
  @override
  List<Object?> get props => [languageResponseData];
}