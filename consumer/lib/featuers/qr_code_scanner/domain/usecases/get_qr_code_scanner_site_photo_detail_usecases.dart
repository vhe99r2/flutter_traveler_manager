import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/sitePhotoData/SitePhotoDetailResponse.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/repositories/repositories.dart';
import 'package:tmo/featuers/sitePreview/data/models/SiteDetailResponse.dart';
import 'package:tmo/featuers/travelers_item/domain/repositories/repositories.dart';
import '../../data/models/QRCodeScanner/QRCodeScannerResponse.dart';

class GetQrCodeScannerSitePhotoDetailUsecases
    implements UseCase<SiteDetailResponse, GetSitePhotoParam> {
  final QRCodeScannerRepository repository;
  GetQrCodeScannerSitePhotoDetailUsecases(this.repository);

  @override
  Future<Either<Failure, SiteDetailResponse>> call(
      GetSitePhotoParam params) {
    return repository.getSitePhotoDetail(params);
  }
}

class GetSitePhotoParam extends Equatable {
  final num siteId;
  final num  photoId;


  const GetSitePhotoParam(
      {required this.siteId, required this.photoId});

  Map<String, dynamic> toJson() =>
      {"siteID": siteId, "photoID": photoId};

  @override
// TODO: implement props
  List<Object?> get props => [siteId, photoId];
}
