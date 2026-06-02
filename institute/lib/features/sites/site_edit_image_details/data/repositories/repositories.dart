import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/data/models/site_message/site_edit_image_detail_response.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/usecases.dart';
import '../../../../../core/network/network_info.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _GetDataSourceChooser = Future<SiteEditImageDetailsDetailResponse>
    Function();

class SiteEditImageDetailsRepositoryImpl
    implements SiteEditImageDetailsRepository {
  final SiteEditImageDetailsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  SiteEditImageDetailsRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, SignupResponse>> onSubmit(
      EditImageDetailsSiteEditImageDetailsParams params) async {
    if (await networkInfo.isConnected) {
      return await _EditImageDetailsSiteEditImageDetails(() {
        return remoteDataSource.editImageDetailsSiteEditImageDetails(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _EditImageDetailsSiteEditImageDetails(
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
      UpdateSiteEditImageDetailsParams params) async {
    if (await networkInfo.isConnected) {
      return await _updateSiteEditImageDetails(() {
        return remoteDataSource.updateSiteEditImageDetails(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _updateSiteEditImageDetails(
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

  Future<Either<Failure, SiteEditImageDetailsDetailResponse>>
      _getSiteEditImageDetailsDetail(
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
  Future<Either<Failure, SiteEditImageDetailsDetailResponse>>
      onGetSiteEditImageDetailsDetailId(int id) async {
    if (await networkInfo.isConnected) {
      return await _getSiteEditImageDetailsDetail(() {
        return remoteDataSource.getSiteEditImageDetailsDetail(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
