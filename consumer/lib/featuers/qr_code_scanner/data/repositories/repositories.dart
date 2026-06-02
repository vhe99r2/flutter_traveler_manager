import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/QRCodeScanner/QRCodeScannerData.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/QRCodeScanner/QRCodeScannerResponse.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/add_qr_code_scanner_response.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/sitePhotoData/SitePhotoDetailResponse.dart';
import 'package:tmo/featuers/qr_code_scanner/data/sources/sources.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/repositories/repositories.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_site_photo_detail_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/remove_qr_code_scanner_usercases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/update_qr_code_scanner_usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';
import '../../../sitePreview/data/models/SiteDetailResponse.dart';

typedef _AddQRCodeScannerDataSourceChooser = Future<AddQRCodeScannerResponse>
    Function();
typedef _GetQRCodeScannerDataSourceChooser = Future<QRCodeScannerData>
    Function();
typedef _GetQRCodeScannerResponseSourceChooser = Future<QRCodeScannerResponse>
    Function();
typedef _GetQRCodeScannerSitePhotoSourceChooser = Future<SiteDetailResponse>
Function();

class QRCodeScannerRepositoryImpl implements QRCodeScannerRepository {
  final QRCodeScannerRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  QRCodeScannerRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, AddQRCodeScannerResponse>> onUpdateQRCodeScanner(
      AddQRCodeScannerParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateQRCodeScanner(() {
        return remoteDataSource.updateQRCodeScanner(params);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, AddQRCodeScannerResponse>> _updateQRCodeScanner(
    _AddQRCodeScannerDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, QRCodeScannerData>> onRemoveQRCodeScanner(
      RemoveQRCodeScannerParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _deleteQRCodeScanner(() {
        return remoteDataSource.removeQRCodeScanner(params);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, QRCodeScannerData>> _deleteQRCodeScanner(
    _GetQRCodeScannerDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, QRCodeScannerResponse>> getQRCodeScanner(
      GetQRCodeScannerParam prams) async {
    if (await networkInfo.isConnected) {
      return await qrCodeScanner(() {
        return remoteDataSource.getQRCodeScanner(prams);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, QRCodeScannerResponse>> qrCodeScanner(
    _GetQRCodeScannerResponseSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  Future<Either<Failure, SiteDetailResponse>> qrCodeScannerSitePhotoDetail(
      _GetQRCodeScannerSitePhotoSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, SiteDetailResponse>> getSitePhotoDetail(GetSitePhotoParam prams) async {
      if (await networkInfo.isConnected) {
        return await qrCodeScannerSitePhotoDetail(() {
          return remoteDataSource.getSitePhotoDetail(prams);
        });
      } else {
        print("No internet available");
        return Left(NetworkFailure(networkErrorMessage));
      }
  }
}
