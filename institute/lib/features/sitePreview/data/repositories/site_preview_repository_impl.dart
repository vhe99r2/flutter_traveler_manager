import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/sitePreview/data/data_sources/remote/site_preview_remote_data_source.dart';
import 'package:tmo_institution/features/sitePreview/data/models/SiteDetailData.dart';
import 'package:tmo_institution/features/sitePreview/domain/use_cases/get_qrcode_generated_usecase.dart';
import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/site_preview_repository.dart';
import '../data_sources/local/user_local_data_source.dart';
import '../models/SiteDetailResponse.dart';

typedef _DataSourceChooser = Future<SiteDetailResponse> Function();
typedef _QrGeneratedDataSourceChooser = Future<List<int>> Function();

class SitePreviewRepositoryImpl implements SitePreviewRepository {
  final SitePreviewRemoteDataSource remoteDataSource;
  final PreviewLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  SitePreviewRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, SiteDetailData>> getSiteDetail(int id) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getTmoSiteDetail(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SiteDetailData>> _authenticate(
    _DataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();

        return Right(remoteResponse.data!);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, String>> getAccessToken() async {
    try {
      final token = await localDataSource.getToken();
      return Right(token);
    } on CacheFailure {
      return Left(CacheFailure());
    }
  }



  Future<Either<Failure, List<int>>> _qrCodeGenerated(
      _QrGeneratedDataSourceChooser getDataSource,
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
  Future<Either<Failure, List<int>>> getQRCodeGenerated(QRCodeGenerationParams params) async{
    if (await networkInfo.isConnected) {
      return await _qrCodeGenerated(() {
        return remoteDataSource.qrCodeGenerate(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
