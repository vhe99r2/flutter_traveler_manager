import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/QRCodeScanner/QRCodeScannerData.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/add_qr_code_scanner_response.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_site_photo_detail_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/remove_qr_code_scanner_usercases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/update_qr_code_scanner_usecases.dart';
import '../../../sitePreview/data/models/SiteDetailResponse.dart';
import '../../data/models/QRCodeScanner/QRCodeScannerResponse.dart';
import '../../data/models/sitePhotoData/SitePhotoDetailResponse.dart';

abstract class QRCodeScannerRepository {
  Future<Either<Failure, AddQRCodeScannerResponse>> onUpdateQRCodeScanner(
      AddQRCodeScannerParams params, int updateId);
  Future<Either<Failure, QRCodeScannerData>> onRemoveQRCodeScanner(
      RemoveQRCodeScannerParams params, int updateId);

  Future<Either<Failure, QRCodeScannerResponse>> getQRCodeScanner(
      GetQRCodeScannerParam prams);
  Future<Either<Failure, SiteDetailResponse>> getSitePhotoDetail(
      GetSitePhotoParam prams);

}
