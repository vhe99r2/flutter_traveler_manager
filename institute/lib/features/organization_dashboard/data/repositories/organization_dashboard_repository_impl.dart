import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_dashboard/domain/repositories/organization_dashboard_repository.dart';
import 'package:tmo_institution/features/organization_dashboard/domain/usecases/get_organization_dashboard_list_usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/organization_dashboard_remote_data_source.dart';
import '../models/organization_dashboard/Organization_dashboard_response.dart';

typedef _CreateItemTypeDataSourceChooser = Future<OrganizationDashboardResponse>
    Function();
typedef _DeleteItemTypeDataSourceChooser = Future<SignupResponse> Function();

class OrganizationDashboardRepositoryImpl
    implements OrganizationDashboardRepository {
  final OrganizationDashboardRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  OrganizationDashboardRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, OrganizationDashboardResponse>> _createItemType(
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
  Future<Either<Failure, OrganizationDashboardResponse>>
      getOrganizationDashboardList(
          OrganizationDashboardListParams params) async {
    if (await networkInfo.isConnected) {
      return await _createItemType(() {
        return remoteDataSource.getOrganizationDashboardList(params);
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
  Future<Either<Failure, SignupResponse>> deleteOrganizationDashboard(
      String id) async {
    if (await networkInfo.isConnected) {
      return await _deleteItemType(() {
        return remoteDataSource.deleteOrganizationDashboard(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
