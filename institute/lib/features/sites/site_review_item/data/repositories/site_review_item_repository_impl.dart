import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteResponse.dart';
import 'package:tmo_institution/features/sites/site_item/domain/usecases/get_site_list_usecase.dart';
import 'package:tmo_institution/features/sites/site_review_item/domain/repositories/site_item_repository.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/site_review_item_remote_data_source.dart';
import '../models/site_publish_request.dart';

typedef _CreateItemTypeDataSourceChooser = Future<TmoSiteResponse> Function();
typedef _DeleteItemTypeDataSourceChooser = Future<SignupResponse> Function();
typedef _UpdateStatusTypeDataSourceChooser = Future<SignupResponse> Function();
class SiteReviewItemRepositoryImpl implements SiteReviewItemRepository {
  final SiteReviewItemRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  SiteReviewItemRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, TmoSiteResponse>> _createItemType(
    _CreateItemTypeDataSourceChooser getDataSource,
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
  Future<Either<Failure, TmoSiteResponse>> getSiteList(
      SiteListParams params) async {
    if (await networkInfo.isConnected) {
      return await _createItemType(() {
        return remoteDataSource.getSiteList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _deleteItemType(
    _DeleteItemTypeDataSourceChooser getDataSource,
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
  Future<Either<Failure, SignupResponse>> deleteSiteItem(String id) async {
    if (await networkInfo.isConnected) {
      return await _deleteItemType(() {
        return remoteDataSource.deleteSiteReviewItem(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, SignupResponse>> deleteSiteReviewItem(String id) async{
    if (await networkInfo.isConnected) {
      return await _deleteItemType(() {
        return remoteDataSource.deleteSiteReviewItem(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }



  Future<Either<Failure, SignupResponse>> _updateStatusItemType(
      _UpdateStatusTypeDataSourceChooser getDataSource,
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
  Future<Either<Failure, SignupResponse>> updateStatus(String id, SitePublishRequest request) async{
    if (await networkInfo.isConnected) {
      return await _updateStatusItemType(() {
        return remoteDataSource.updateSiteStatusSiteReviewItem(id, request);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
