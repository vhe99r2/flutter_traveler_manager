import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_item/domain/repositories/site_item_repository.dart';
import 'package:tmo_institution/features/sites/site_item/domain/usecases/get_site_list_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/site_item_remote_data_source.dart';
import '../models/TmoSiteResponse.dart';

typedef _CreateItemTypeDataSourceChooser = Future<TmoSiteResponse> Function();
typedef _DeleteItemTypeDataSourceChooser = Future<SignupResponse> Function();
typedef _DuplicateDataSourceChooser = Future<SignupResponse> Function();

class SiteItemRepositoryImpl implements SiteItemRepository {
  final SiteItemRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  SiteItemRepositoryImpl({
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
        return remoteDataSource.deleteSiteItem(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _createDuplicateSite(
      _DuplicateDataSourceChooser getDataSource,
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
  Future<Either<Failure, SignupResponse>> createDuplicateSite(String id) async{
    if (await networkInfo.isConnected) {
      return await _createDuplicateSite(() {
        return remoteDataSource.createDuplicateSite(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
