import 'dart:io';

import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_site_photo_detail_usecases.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/get_connected_travelers_usecases.dart';

import '../../../sitePreview/domain/use_cases/submit_report_content_usecase.dart';

abstract class QRCodeScannerEvent {}

class AddFileEvent extends QRCodeScannerEvent {
  final File newFile;

  AddFileEvent(this.newFile);
}

class RemoveFileEvent extends QRCodeScannerEvent {
  final File newFile;

  RemoveFileEvent(this.newFile);
}

class GetQRCodeScannerEvent extends QRCodeScannerEvent {
  GetQRCodeScannerEvent();
}

class GetSitePhotoDetail extends QRCodeScannerEvent {
  final GetSitePhotoParam param;
  GetSitePhotoDetail(this.param);
}

class ToggleViewEvent extends QRCodeScannerEvent {}

class UpdateFilesEvent extends QRCodeScannerEvent {
  final List<File> newFiles;
  UpdateFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class RemoveQRCodeScannerEvent extends QRCodeScannerEvent {
  final int removeId;
  RemoveQRCodeScannerEvent(this.removeId);
  @override
  List<Object?> get props => [removeId];
}
class SubmitRatingEvent extends QRCodeScannerEvent {
  final int siteId;
  final int rating;
  final String? comments;

  SubmitRatingEvent({
    required this.siteId,
    required this.rating,
    this.comments,
  });
}
class FollowOrganizationEvent extends QRCodeScannerEvent {
  final String orgId;
  final bool follow;

  FollowOrganizationEvent({required this.orgId, required this.follow});
}
class AddToSavePhoto extends QRCodeScannerEvent {
  final int photoId;
  AddToSavePhoto(this.photoId);
}
class AddSiteVisitEvent extends QRCodeScannerEvent {
  final int siteId;

  AddSiteVisitEvent(this.siteId);

}

class SubmitReportContentEvent extends QRCodeScannerEvent {
  final SubmitReportContentParams params;
  SubmitReportContentEvent({
    required this.params,
  });
}