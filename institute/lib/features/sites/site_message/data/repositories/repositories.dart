import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/site_create/site_create_detail_response.dart';
import 'package:tmo_institution/features/sites/site_message/data/models/site_message/create_tmo_site_response.dart';
import 'package:tmo_institution/features/sites/site_message/data/models/site_message/site_message_detail_response.dart';
import 'package:tmo_institution/features/sites/site_message/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_message/domain/repositories/repositories.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _createTmoSiteDataSourceChooser = Future<CreateTmoSiteResponse> Function();
typedef _GetDataSourceChooser = Future<SiteMessageDetailResponse> Function();
typedef _GetSiteCreateDetaiDataSourceChooser = Future<SiteCreateDetailResponse> Function();

class SiteMessageRepositoryImpl implements SiteMessageRepository {
  final SiteMessageRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  SiteMessageRepositoryImpl({required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, CreateTmoSiteResponse>> onSubmit(
      CreateSiteParams params) async {
    if (await networkInfo.isConnected) {
      return await _createSite(() {
        return remoteDataSource.createSite(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateTmoSiteResponse>> _createSite(_createTmoSiteDataSourceChooser getDataSource,) async {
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
      return Left(NetworkFailure("No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, CreateTmoSiteResponse>> onUpdate(
      CreateSiteParams params) async {
    if (await networkInfo.isConnected) {
      return await _updateSite(() {
        return remoteDataSource.updateSite(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateTmoSiteResponse>> _updateSite(
    _createTmoSiteDataSourceChooser getDataSource,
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
      return Left(NetworkFailure("No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  Future<Either<Failure, SiteCreateDetailResponse>> _getSiteCreateDetail(
    _GetSiteCreateDetaiDataSourceChooser getDataSource,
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
      return Left(NetworkFailure("No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, SiteCreateDetailResponse>> onGetSiteCreateDetail(
      int id) async {
    if (await networkInfo.isConnected) {
      return await _getSiteCreateDetail(() {
        return remoteDataSource.getSiteCreateDetail(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
