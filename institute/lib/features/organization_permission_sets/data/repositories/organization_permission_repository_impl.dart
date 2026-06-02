import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDetailResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/organization_permission/Create_organization_permission_response.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/repositories/organization_permission_repository.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/create_organization_permission_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/get_organization_permission_detail_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/get_organization_permission_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/organization_permission_remote_data_source.dart';

typedef _DataSourceChooser = Future<OrganizationPermissionResponse> Function();
typedef _DetailDataSourceChooser = Future<OrganizationPermissionDetailResponse>
    Function();

typedef _AdminModuleDataSourceChooser = Future<AdminModuleResponse> Function();

typedef _CreateOrganizationPermissionDataSourceChooser
    = Future<CreateOrganizationPermissionResponse> Function();

class OrganizationPermissionRepositoryImpl
    implements OrganizationPermissionRepository {
  final OrganizationPermissionRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  OrganizationPermissionRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, OrganizationPermissionResponse>> _authenticate(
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
  Future<Either<Failure, OrganizationPermissionResponse>>
      getOrganizationPermission(
          OrganizationPermissionCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getOrganizationPermissionList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, OrganizationPermissionDetailResponse>>
      getOrganizationPermissionDetail(
          OrganizationPermissionDetailParams params) async {
    if (await networkInfo.isConnected) {
      return await _getOrganizationPermissionDetail(() {
        return remoteDataSource.getOrganizationPermissionDetail(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, OrganizationPermissionDetailResponse>>
      _getOrganizationPermissionDetail(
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
  Future<Either<Failure, AdminModuleResponse>>
      getOrganizationPermissionAdminModules(NoParams params) async {
    if (await networkInfo.isConnected) {
      return await _getOrganizationPermissionAdminModules(() {
        return remoteDataSource
            .getOrganizationPermissionAdminModulesList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, AdminModuleResponse>>
      _getOrganizationPermissionAdminModules(
    _AdminModuleDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateOrganizationPermissionResponse>>
      createOrganizationPermission(
          CreateOrganizationPermissionParams params) async {
    if (await networkInfo.isConnected) {
      return await _createOrganizationPermission(() {
        return remoteDataSource.creatOrganizationPermissionList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationPermissionResponse>>
      _createOrganizationPermission(
    _CreateOrganizationPermissionDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateOrganizationPermissionResponse>>
      updateOrganizationPermission(
          CreateOrganizationPermissionParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSource(() {
        return remoteDataSource.updateOrganizationPermissionData(
            params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationPermissionResponse>> _updateSource(
    _CreateOrganizationPermissionDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateOrganizationPermissionResponse>>
      deleteOrganizationPermission(int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteOrganizationPermission(() {
        return remoteDataSource.deleteOrganizationPermissionData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationPermissionResponse>>
      _deleteOrganizationPermission(
    _CreateOrganizationPermissionDataSourceChooser getDataSource,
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
