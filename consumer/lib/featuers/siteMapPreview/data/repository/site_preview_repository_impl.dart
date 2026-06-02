// repositories/site_preview_repository_impl.dart

import 'package:dartz/dartz.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/network/network_info.dart';
import 'package:tmo/featuers/siteMapPreview/data/data_sources/remote/site_preview_deep_linking_remote_data_source.dart';

import '../../../explore/domain/use_cases/get_Site_preview_encripted_id_usecase.dart';
import '../../domain/repository/site_preview_repository.dart';
import '../models/site_preview_response.dart';


typedef _DataSourceChooser = Future<SitePreviewResponse> Function();

class SitePreviewRepoImpl implements SitePreviewRepo {
  final SitePreviewDeepLinkingRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  SitePreviewRepoImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, SitePreviewResponse>> getSitePreview(int siteId) async {
    return await _getData(() {
      return remoteDataSource.getSitePreview(siteId);
    });
  }

  Future<Either<Failure, SitePreviewResponse>> _getData(
      _DataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on ExceptionFailure catch (e) {
        return Left(ExceptionFailure(e.message));
      }
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SitePreviewResponse>> _getDataEncripted(
      _DataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on ExceptionFailure catch (e) {
        return Left(ExceptionFailure(e.message));
      }
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  @override
  Future<Either<Failure, SitePreviewResponse>> getSitePreviewEncripted(SitePreviewEncriptedParams siteId) async{
    return await _getDataEncripted(() {
      return remoteDataSource.getSitePreviewEncripted(siteId);
    });
  }
}