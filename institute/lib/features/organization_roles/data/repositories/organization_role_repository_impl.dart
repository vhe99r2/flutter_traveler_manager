import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/data_sources/remote/organization_role_remote_data_source.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleDetailResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/organization_role/Create_organization_role_response.dart';
import 'package:tmo_institution/features/organization_roles/domain/repositories/organization_role_repository.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/create_organization_role_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/get_organization_role_detail_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/get_organization_role_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';

typedef _DataSourceChooser = Future<OrganizationRoleResponse> Function();
typedef _DetailDataSourceChooser = Future<OrganizationRoleDetailResponse>
    Function();

typedef _AdminModuleDataSourceChooser = Future<AdminModuleResponse> Function();

typedef _CreateOrganizationRoleDataSourceChooser
    = Future<CreateOrganizationRoleResponse> Function();

class OrganizationRoleRepositoryImpl implements OrganizationRoleRepository {
  final OrganizationRoleRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  OrganizationRoleRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, OrganizationRoleResponse>> _authenticate(
    _DataSourceChooser getDataSource,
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
  Future<Either<Failure, OrganizationRoleResponse>> getOrganizationRole(
      OrganizationRoleCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getOrganizationRoleList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, OrganizationRoleDetailResponse>>
      getOrganizationRoleDetail(OrganizationRoleDetailParams params) async {
    if (await networkInfo.isConnected) {
      return await _getOrganizationRoleDetail(() {
        return remoteDataSource.getOrganizationRoleDetail(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, OrganizationRoleDetailResponse>>
      _getOrganizationRoleDetail(
    _DetailDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateOrganizationRoleResponse>>
      createOrganizationRole(CreateOrganizationRoleParams params) async {
    if (await networkInfo.isConnected) {
      return await _createOrganizationRole(() {
        return remoteDataSource.creatOrganizationRoleList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationRoleResponse>>
      _createOrganizationRole(
    _CreateOrganizationRoleDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateOrganizationRoleResponse>>
      updateOrganizationRole(
          CreateOrganizationRoleParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSource(() {
        return remoteDataSource.updateOrganizationRoleData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationRoleResponse>> _updateSource(
    _CreateOrganizationRoleDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateOrganizationRoleResponse>>
      deleteOrganizationRole(int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteOrganizationRole(() {
        return remoteDataSource.deleteOrganizationRoleData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationRoleResponse>>
      _deleteOrganizationRole(
    _CreateOrganizationRoleDataSourceChooser getDataSource,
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
