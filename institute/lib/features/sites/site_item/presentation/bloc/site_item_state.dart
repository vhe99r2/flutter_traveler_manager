import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';

import '../../../../Activity/data/models/Meta.dart';

abstract class SiteItemState extends Equatable {
  const SiteItemState();

  @override
  List<Object> get props => [];
}

class SiteItemInitial extends SiteItemState {}

final class SiteItemListLoading extends SiteItemState {}

final class SiteItemListSuccess extends SiteItemState {
  final List<TmoSiteDataItems> response;
  final Meta? meta; // Add this line
  const SiteItemListSuccess(this.response, [this.meta]);
}

final class DeleteItemListSuccess extends SiteItemState {
  final SignupResponse response;
  const DeleteItemListSuccess(this.response);
}

final class CheckAccessPlanSiteSuccess extends SiteItemState {
  final bool isActive;
  final int index;
  const CheckAccessPlanSiteSuccess(this.isActive,this.index);
}

final class CreateDuplicateSiteSuccess extends SiteItemState {
  final SignupResponse response;
  const CreateDuplicateSiteSuccess(this.response);
}

final class SiteItemListFail extends SiteItemState {
  final Failure failure;
  const SiteItemListFail(this.failure);

  @override
  List<Object> get props => [failure];
}

class SiteMessageUpdateDataSuccess extends SiteItemState {
  final TmoSiteDataItems? createdSiteDataItems;
  SiteMessageUpdateDataSuccess(this.createdSiteDataItems);
}

final class UpdateSiteStatusSuccess extends SiteItemState {
  final SignupResponse response;
  const UpdateSiteStatusSuccess(this.response);
}

class GetCurrentLocationItemState extends SiteItemState {
  final LatLng currentLatlng;
  GetCurrentLocationItemState(this.currentLatlng);
  @override
  List<Object> get props => [currentLatlng];
}