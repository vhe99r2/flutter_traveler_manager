import 'dart:io';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/data/models/verifyPayment/verify_payment_data.dart';
import 'package:tmo/featuers/explore/data/models/defaulte_location/defaulte_location_data.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/models/get_organization_detail_response.dart';

import '../../../../explore/data/models/ticket_invite_response.dart';

abstract class OrganizationDetailState {}

class OrganizationDetailInitial extends OrganizationDetailState {}

class OrganizationDetailUpdated extends OrganizationDetailState {
  final bool isGrid;
  final List<File> selectedFiles;

  OrganizationDetailUpdated(
      {required this.isGrid, required this.selectedFiles});
}

class AddPhotoMediaSuccess extends OrganizationDetailState {
  //
  final GetOrganizationDetailResponse addPhotoResponse;
  AddPhotoMediaSuccess(
      {required this.addPhotoResponse,
      required GetOrganizationDetailResponse addOrganizationDetailResponse});
}

class OrganizationDetailFailure extends OrganizationDetailState {
  final Failure failure;

  OrganizationDetailFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class OrganizationDetailLoading extends OrganizationDetailState {}

class OrganizationFollowSuccess extends OrganizationDetailState {
  final String? messageSuccess;
  OrganizationFollowSuccess({required this.messageSuccess});
}

class AddOrganizationDetailSuccess extends OrganizationDetailState {
  //
  final GetOrganizationDetailData? organizationDetailData;
  AddOrganizationDetailSuccess({required this.organizationDetailData});
}

class MediaFailure extends OrganizationDetailState {
  final Failure failure;

  MediaFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class OrganizationSitePreviewByDeeplinkState extends OrganizationDetailState {
  final TmoSiteNearByItems site;
  OrganizationSitePreviewByDeeplinkState(this.site);
}

class OrganizationFreeSiteState extends OrganizationDetailState {
  final TmoSiteNearByItems item;
  OrganizationFreeSiteState(this.item);
}

class OrganizationCheckPaymentStatusState extends OrganizationDetailState {
  final TicketInviteResponse response;
  final TmoSiteNearByItems item;
  OrganizationCheckPaymentStatusState(this.response, this.item);
}

class OrganizationGetDefaultLocationSuccessState extends OrganizationDetailState {
  final DefaultLocationData response;
  OrganizationGetDefaultLocationSuccessState(this.response);
}

class OrganizationFetchCurrentLocationState extends OrganizationDetailState {
  final Position currentPosition;
  OrganizationFetchCurrentLocationState(this.currentPosition);
}
