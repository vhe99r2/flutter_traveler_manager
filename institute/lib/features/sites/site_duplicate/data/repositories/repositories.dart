import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_duplicate/domain/repositories/repositories.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';
import '../models/create_duplicate_tmo_site_response.dart';
import '../models/language/language_response.dart';

typedef _createTmoSiteDataSourceChooser = Future<CreateDuplicateTmoSiteResponse>
    Function();
typedef _GetDataSourceChooser = Future<LanguageResponse> Function();
typedef _GetSiteCreateDetaiDataSourceChooser = Future<LanguageResponse>
    Function();

class SiteDuplicateRepositoryImpl implements SiteDuplicateRepository {
  final SiteDuplicateRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  SiteDuplicateRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, CreateDuplicateTmoSiteResponse>> onSubmit(
      CreateDuplicateSiteParams params) async {
    if (await networkInfo.isConnected) {
      return await _createSite(() {
        return remoteDataSource.createSite(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateDuplicateTmoSiteResponse>> _createSite(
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
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  // @override
  // Future<Either<Failure, CreateDuplicateSiteRepsone>> onUpdate(
  //     CreateDuplicateSiteParams params) async {
  //   // if (await networkInfo.isConnected) {
  //   //   return await _updateSite(() {
  //   //   //  return remoteDataSource.updateSite(params);
  //   //   });
  //   // } else {
  //   //  
  //   //   return Left(NetworkFailure(networkErrorMessage));
  //   // }
  // }



  Future<Either<Failure, LanguageResponse>> _getSiteCreateDetail(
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
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, LanguageResponse>> onGetLanguagesDetail() async {
    if (await networkInfo.isConnected) {
      return await _getSiteCreateDetail(() {
        return remoteDataSource.getLanguagesDetail();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
