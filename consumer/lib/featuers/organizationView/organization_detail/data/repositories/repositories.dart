import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/models/get_organization_detail_response.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/sources/sources.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/repositories/repositories.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/follow_organization_detail_usercases.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/get_organization_detail_usecases.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import '../../../../../../core/constant/strings.dart';
import '../../../../../../core/network/network_info.dart';
import '../../../../sitePreview/data/models/FollowOrganisation.dart';

typedef _DataSourceChooser = Future<FollowOrganizationResponse> Function();
typedef _GetOrganizationDetailDataSourceChooser
    = Future<GetOrganizationDetailResponse> Function();

class OrganizationDetailRepositoryImpl implements OrganizationDetailRepository {
  final OrganizationDetailRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  OrganizationDetailRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, GetOrganizationDetailResponse>>
      onGetOrganizationDetail(
          GetOrganizationDetailParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _getOrganizationDetail(() {
        return remoteDataSource.getOrganizationDetail(params);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, GetOrganizationDetailResponse>> _getOrganizationDetail(
    _GetOrganizationDetailDataSourceChooser getDataSource,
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
  Future<Either<Failure, FollowOrganizationResponse>> onFollowOrganizationDetail(
      FollowOrganizationDetailParams params) async {
    if (await networkInfo.isConnected) {
      return await _followOrganizationDetail(() {
        return remoteDataSource.followOrganizationDetail(params);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, FollowOrganizationResponse>> _followOrganizationDetail(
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
}
