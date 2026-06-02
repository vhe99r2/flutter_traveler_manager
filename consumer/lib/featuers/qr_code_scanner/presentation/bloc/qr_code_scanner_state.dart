import 'dart:io';

import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/QRCodeScanner/QRCodeScannerData.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/add_qr_code_scanner_response.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/sitePhotoData/SitePhotoDetailResponse.dart';
import 'package:tmo/featuers/travelers_item/data/models/add_travelers_response.dart';
import 'package:tmo/featuers/travelers_item/data/models/user_connection_response.dart';

import '../../../sitePreview/data/models/FollowOrganisation.dart';
import '../../../sitePreview/data/models/RatingResponse.dart';
import '../../../sitePreview/data/models/ReportContentResponse.dart';
import '../../../sitePreview/data/models/SiteDetailResponse.dart';
import '../../../sitePreview/data/models/addFavourite/AddFavouriteResponse.dart';
import '../../data/models/QRCodeScanner/QRCodeScannerDataItems.dart';

abstract class QRCodeScannerState {}

class QRCodeScannerInitial extends QRCodeScannerState {}

class QRCodeScannerUpdated extends QRCodeScannerState {
  final bool isGrid;
  final List<File> selectedFiles;

  QRCodeScannerUpdated({required this.isGrid, required this.selectedFiles});
}

class AddPhotoMediaSuccess extends QRCodeScannerState {
  //
  final AddQRCodeScannerResponse addPhotoResponse;
  AddPhotoMediaSuccess(
      {required this.addPhotoResponse,
      required AddQRCodeScannerResponse addQRCodeScannerResponse});
}

class QRCodeScannerFailure extends QRCodeScannerState {
  final Failure failure;

  QRCodeScannerFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class QRCodeScannerLoading extends QRCodeScannerState {}

class RemoveConnectionSuccess extends QRCodeScannerState {
  final QRCodeScannerData qrCodeScannerData;
  RemoveConnectionSuccess({required this.qrCodeScannerData});
}

class AddQRCodeScannerSuccess extends QRCodeScannerState {
  //
  final AddQRCodeScannerResponse addQRCodeScannerResponse;
  AddQRCodeScannerSuccess({required this.addQRCodeScannerResponse});
}

class GetQRCodeScannerSuccess extends QRCodeScannerState {
  final List<QRCodeScannerDataItems> connectedQRCodeScannerResponse;
  GetQRCodeScannerSuccess({required this.connectedQRCodeScannerResponse});
}


class GetSitePhotoDetailSuccess extends QRCodeScannerState{
  final SiteDetailResponse response;
  GetSitePhotoDetailSuccess({required this.response});
}

class MediaFailure extends QRCodeScannerState {
  final Failure failure;

  MediaFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class GetConnectedTravelerFailure extends QRCodeScannerState {
  final Failure failure;

  GetConnectedTravelerFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
class RatingSubmittedSuccess extends QRCodeScannerState {
  final RatingResponse response;
  RatingSubmittedSuccess(this.response);
}
final class RatingSubmittingState extends QRCodeScannerState {}

class FollowOrganizationSuccess extends QRCodeScannerState {
  final FollowOrganizationResponse response;

  FollowOrganizationSuccess(this.response);
}
final class AddToSavePhotoApiSuccess extends QRCodeScannerState {
  final AddFavouriteResponse response;
  AddToSavePhotoApiSuccess(this.response);
}
final class RemoveFromFavouriteApiSuccess extends QRCodeScannerState {
  final AddFavouriteResponse response;
  RemoveFromFavouriteApiSuccess(this.response);
}
class SitePreviewFail extends QRCodeScannerState {
  final Failure failure;
  SitePreviewFail(this.failure);
  @override
  List<Object> get props => [failure];
}
class AddSiteVisitSuccess extends QRCodeScannerState {
  final dynamic response;

  AddSiteVisitSuccess(this.response);

  @override
  List<Object> get props => [response];
}

final class ReportContentSubmittingSuccessState extends QRCodeScannerState {
  final ReportContentResponse response;
  ReportContentSubmittingSuccessState(this.response);
}