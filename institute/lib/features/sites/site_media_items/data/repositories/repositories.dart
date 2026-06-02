import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_media_items/data/models/site_media_items/Site_media_Items_detail_response.dart';
import 'package:tmo_institution/features/sites/site_media_items/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _DataSourceDeleteTmoSitePhoto = Future<SignupResponse> Function();
typedef _GetDataSourceChooser = Future<SiteMediaItemsDetailResponse> Function();

class SiteMediaItemsRepositoryImpl implements SiteMediaItemsRepository {
  final SiteMediaItemsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  SiteMediaItemsRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, SignupResponse>> onSubmit(
      CreateSiteMediaItemsParams params) async {
    if (await networkInfo.isConnected) {
      return await _createSiteMediaItems(() {
        return remoteDataSource.createSiteMediaItems(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _createSiteMediaItems(
    _DataSourceChooser getDataSource,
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
  Future<Either<Failure, SignupResponse>> onUpdate(
      UpdateSiteMediaItemsParams params) async {
    if (await networkInfo.isConnected) {
      return await _updateSiteMediaItems(() {
        return remoteDataSource.updateSiteMediaItems(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _updateSiteMediaItems(
    _DataSourceChooser getDataSource,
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

  Future<Either<Failure, SiteMediaItemsDetailResponse>>
      _getSiteMediaItemsDetail(
    _GetDataSourceChooser getDataSource,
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
  Future<Either<Failure, SiteMediaItemsDetailResponse>>
      onGetSiteMediaItemsDetailId(int id) async {
    if (await networkInfo.isConnected) {
      return await _getSiteMediaItemsDetail(() {
        return remoteDataSource.getSiteMediaItemsDetail(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  Future<Either<Failure, SignupResponse>>
  _deleteTmoSitePhotoById(
      _DataSourceDeleteTmoSitePhoto getDataSource,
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
  Future<Either<Failure, SignupResponse>> onDeleteTmoSitePhoto(int id) async{
    if (await networkInfo.isConnected) {
      return await _deleteTmoSitePhotoById(() {
        return remoteDataSource.deleteTmoSitePhoto(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
