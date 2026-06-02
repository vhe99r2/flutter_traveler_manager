import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteImagesResponse.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteObjects.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Generate_image_site_select_media_detail_response%20copy.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Site_select_media_dataItems.dart';

import '../../data/models/OrganizationSiteVideosResponse.dart';

abstract class SiteSelectMediaState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SiteSelectMediaPopupInitial extends SiteSelectMediaState {}

class SiteSelectMediaPopupLoading extends SiteSelectMediaState {}

class SiteSelectMediaPopupSuccess extends SiteSelectMediaState {}

class SiteSelectMediaPopupFailure extends SiteSelectMediaState {
  final Failure failure;

  SiteSelectMediaPopupFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class GenerateImageSiteSelectMediaPopupSuccess extends SiteSelectMediaState {
  final GenerateImageSiteSelectMediaData? imageGenerate;

  GenerateImageSiteSelectMediaPopupSuccess(this.imageGenerate);

  @override
  List<Object?> get props => [imageGenerate];
}

class SiteSelectMediaUpdateDataSuccess extends SiteSelectMediaState {
  final String videoLink;
  final int videoId;
  SiteSelectMediaUpdateDataSuccess(this.videoLink, this.videoId);
  @override
  List<Object?> get props => [videoLink];
}

class SiteSelectMediaDeletePhotoDataSuccess extends SiteSelectMediaState {}

class GetSiteSelectMediaDataSuccess extends SiteSelectMediaState {
  final SiteSelectMediaDataItems siteSelectMediaDataItems;
  GetSiteSelectMediaDataSuccess(this.siteSelectMediaDataItems);
  @override
  List<Object?> get props => [SiteSelectMediaDataItems];
}

class GetImagesSiteSuccess extends SiteSelectMediaState {
  final List<OrganizationSiteImagesData> siteImagesItems;
  GetImagesSiteSuccess(this.siteImagesItems);
  @override
  List<Object?> get props => [SiteSelectMediaDataItems];
}
class GetVideosSiteSuccess extends SiteSelectMediaState {
  final List<OrganizationSiteVideosData> siteVideosItems;
  GetVideosSiteSuccess(this.siteVideosItems);
}
class GetObjectsSiteSuccess extends SiteSelectMediaState {
  final List<OrganizationSiteObjectsData> siteObjectsItems;
  GetObjectsSiteSuccess(this.siteObjectsItems);
  @override
  List<Object?> get props => [SiteSelectMediaDataItems];
}


class DeleteTmoSiteSavedPhotoSuccessState extends SiteSelectMediaState{
  final int index;
  DeleteTmoSiteSavedPhotoSuccessState(this.index);
  @override
  List<Object?> get props => [index];
}