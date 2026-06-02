import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/check_name/CheckSiteNameResponse.dart';
// import 'package:tmo_institution/features/sites/site_create/data/models/region_level/Region_level_response.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/site_create/site_create_detail_response.dart';
import 'package:tmo_institution/features/sites/site_create/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_create/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/get_site_name_avaiablity_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';
import '../../domain/usecases/update_usecases.dart';
import '../models/region_level/region_level_response.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _GetDataSourceChooser = Future<SiteCreateDetailResponse> Function();
typedef _GetSiteNameAvailableSourceChooser = Future<CheckSiteNameResponse> Function();
typedef _GetRegionLevelSourceChooser = Future<RegionLevelResponse> Function();

class SiteCreateRepositoryImpl implements SiteCreateRepository {
  final SiteCreateRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  SiteCreateRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, SignupResponse>> onSubmit(
      CreateSiteCreateParams params) async {
    if (await networkInfo.isConnected) {
      return await _createSiteCreate(() {
        return remoteDataSource.createSiteCreate(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _createSiteCreate(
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
      UpdateSiteCreateParams params) async {
    if (await networkInfo.isConnected) {
      return await _updateSiteCreate(() {
        return remoteDataSource.updateSiteCreate(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _updateSiteCreate(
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

  Future<Either<Failure, SiteCreateDetailResponse>> _getSiteCreateDetail(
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
  Future<Either<Failure, SiteCreateDetailResponse>> onGetSiteCreateDetailId(
      int id) async {
    if (await networkInfo.isConnected) {
      return await _getSiteCreateDetail(() {
        return remoteDataSource.getSiteCreateDetail(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  Future<Either<Failure, CheckSiteNameResponse>> _getSiteNameAvailable(
      _GetSiteNameAvailableSourceChooser getDataSource,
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
  Future<Either<Failure, CheckSiteNameResponse>> onCheckSiteName(CheckSiteNameParams params) async {
    if (await networkInfo.isConnected) {
      return await _getSiteNameAvailable(() {
        return remoteDataSource.checkSiteName(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, RegionLevelResponse>> _getRegionLevel(
    _GetRegionLevelSourceChooser getDataSource,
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
  Future<Either<Failure, RegionLevelResponse>> getRegionLevel() async{
    if (await networkInfo.isConnected) {
      return await _getRegionLevel(() {
        return remoteDataSource.getRegionLevel();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
