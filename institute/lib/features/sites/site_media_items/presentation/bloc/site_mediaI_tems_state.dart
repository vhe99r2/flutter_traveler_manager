import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_media_items/data/models/site_media_items/Site_media_items_dataItems.dart';

abstract class SiteMediaItemsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SiteMediaItemsPopupInitial extends SiteMediaItemsState {}

class SiteMediaItemsPopupLoading extends SiteMediaItemsState {}

class SiteMediaItemsPopupSuccess extends SiteMediaItemsState {}

class SiteMediaItemsPopupFailure extends SiteMediaItemsState {
  final Failure failure;

  SiteMediaItemsPopupFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class SiteMediaItemsUpdateDataSuccess extends SiteMediaItemsState {}

class SiteMediaItemsDeletePhotoDataSuccess extends SiteMediaItemsState {}

class GetSiteMediaItemsDataSuccess extends SiteMediaItemsState {
  final SiteMediaItemsDataItems siteMediaItemsDataItems;
  GetSiteMediaItemsDataSuccess(this.siteMediaItemsDataItems);
  @override
  List<Object?> get props => [SiteMediaItemsDataItems];
}

class DeleteTmoSitePhotoSuccess extends SiteMediaItemsState {
  final int index;
  DeleteTmoSitePhotoSuccess(this.index);
  @override
  List<Object?> get props => [index];
}
