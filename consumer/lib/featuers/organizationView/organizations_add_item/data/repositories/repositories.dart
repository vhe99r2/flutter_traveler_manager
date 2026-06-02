import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/data/models/organizations_user/OrganizationsItemData.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/data/models/organizations_user/OrganizationsItemResponse.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/data/sources/sources.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/repositories/repositories.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/usecases/delete_organizations_Item_usercases.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/usecases/get_connected_organizations_Item_usecases.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/usecases/get_connected_organizations_Item_usecases.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import '../../../../../../core/constant/strings.dart';
import '../../../../../../core/network/network_info.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _GetConnectedDataSourceChooser = Future<OrganizationsAddItemResponse>
    Function();
typedef _OrganizationsAddItemDataSourceChooser
    = Future<OrganizationsAddItemData> Function();

class OrganizationsAddItemRepositoryImpl
    implements OrganizationsAddItemRepository {
  final OrganizationsAddItemRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  OrganizationsAddItemRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, SignupResponse>> onDeleteOrganizationsAddItem(
      DeleteOrganizationsAddItemParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _deleteOrganizationsAddItem(() {
        return remoteDataSource.deletOrganizationsAddItem(params);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _deleteOrganizationsAddItem(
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
  Future<Either<Failure, OrganizationsAddItemResponse>> getOrganizationsAddItem(
      GetOrganizationsAddParam prams) async {
    if (await networkInfo.isConnected) {
      return await _OrganizationsAddItems(() {
        return remoteDataSource.getConnectedUser(prams);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, OrganizationsAddItemResponse>> _OrganizationsAddItems(
    _GetConnectedDataSourceChooser getDataSource,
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
}
