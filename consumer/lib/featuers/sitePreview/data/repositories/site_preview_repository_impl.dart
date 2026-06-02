import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/sitePreview/data/models/ReportContentResponse.dart';
import 'package:tmo/featuers/sitePreview/data/models/addFavourite/AddFavouriteResponse.dart';
import 'package:tmo/featuers/sitePreview/domain/use_cases/submit_report_content_usecase.dart';
import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/site_preview_repository.dart';
import '../../domain/use_cases/site_preview_usecase.dart';
import '../data_sources/local/user_local_data_source.dart';
import '../data_sources/remote/site_preview_remote_data_source.dart';
import '../models/RatingResponse.dart';
import '../models/SiteDetailData.dart';
import '../models/SiteDetailResponse.dart';

typedef _DataSourceChooser = Future<SiteDetailResponse> Function();
typedef _AddTOFavouriteDataSourceChooser = Future<AddFavouriteResponse> Function();
typedef _RemoveFromFavouriteDataSourceChooser = Future<AddFavouriteResponse> Function();
typedef _AddToVisited = Future<AddFavouriteResponse> Function();
typedef _reportContentSubmit = Future<ReportContentResponse> Function();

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
  Future<Either<Failure, SiteDetailData>> getSiteDetail(SitePreviewParams id) async{
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getTmoSiteDetail(id);
      });
    }  else {
      print("No internet available");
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
      return Left(NetworkFailure("No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, String>> getAccessToken()async {
    try {
      final token = await localDataSource.getToken();
      return Right(token);
    } on CacheFailure {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, AddFavouriteResponse>> addToFavourite(int id) async{
    if (await networkInfo.isConnected) {
      return await _addToFavourite(() {
        return remoteDataSource.addToFavourite(id);
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, AddFavouriteResponse>> _addToFavourite(
      _AddTOFavouriteDataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();

        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure("No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }



  Future<Either<Failure, AddFavouriteResponse>> _removeFromFavourite(
      _RemoveFromFavouriteDataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();

        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure("No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }
  @override
  Future<Either<Failure, AddFavouriteResponse>> removeFromFavourite(int id)  async{
    if (await networkInfo.isConnected) {
      return await _removeFromFavourite(() {
        return remoteDataSource.removeFormFavourite(id);
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  Future<Either<Failure, AddFavouriteResponse>> _addToVisited(
      _AddToVisited getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();

        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure("No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, AddFavouriteResponse>> addToVisitedSite(int id) async{
    if (await networkInfo.isConnected) {
      return await _addToVisited(() {
        return remoteDataSource.visitedSite(id);
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, AddFavouriteResponse>> addToSavePhoto(int photoId) async{
    if (await networkInfo.isConnected) {
      return await _addToFavourite(() {
        return remoteDataSource.addToSavePhoto(photoId);
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
  @override
  Future<Either<Failure, RatingResponse>> submitRating(int siteId, int rating, {String? comments}) async {
    if (await networkInfo.isConnected) {
      return await _submitRating(() {
        return remoteDataSource.submitRating(siteId, rating, comments: comments);
      });
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, RatingResponse>> _submitRating(
      Future<RatingResponse> Function() getDataSource) async {
    try {
      final remoteResponse = await getDataSource();
      return Right(remoteResponse);
    } on Failure catch (failure) {
      return Left(failure);
    }
  }


  Future<Either<Failure, ReportContentResponse>>_submitReportContent(_reportContentSubmit getDataSource) async {
    try {
      final remoteResponse = await getDataSource();
      return Right(remoteResponse);
    } on Failure catch (failure) {
      return Left(failure);
    }

  }


  @override
  Future<Either<Failure, ReportContentResponse>> submitReportContent(SubmitReportContentParams params)  async{
    if (await networkInfo.isConnected) {
      return await _submitReportContent(() {
        return remoteDataSource.submitReportContent(params);
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
