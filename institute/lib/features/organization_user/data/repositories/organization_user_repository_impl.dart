import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_user/data/data_sources/remote/organization_user_remote_data_source.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDetailResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/organization_user/Create_organization_user_response.dart';
import 'package:tmo_institution/features/organization_user/domain/repositories/organization_user_repository.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/create_organization_user_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/get_organization_user_detail_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/get_organization_user_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../models/OrganisationUserDataResponse.dart';
import '../models/resentEmail/resent_email_response.dart';

typedef _DataSourceChooser = Future<OrganizationUserResponse> Function();
typedef _DataSourceChooserResentEmail = Future<ResentEmailResponse> Function();
typedef _DetailDataSourceChooser = Future<SingleOrganizationUserResponse>
    Function();

typedef _AdminModuleDataSourceChooser = Future<AdminModuleResponse> Function();

typedef _CreateOrganizationUserDataSourceChooser
    = Future<CreateOrganizationUserResponse> Function();

class OrganizationUserRepositoryImpl implements OrganizationUserRepository {
  final OrganizationUserRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  OrganizationUserRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, OrganizationUserResponse>> _authenticate(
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
  Future<Either<Failure, OrganizationUserResponse>> getOrganizationUser(
      OrganizationUserCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getOrganizationUserList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, SingleOrganizationUserResponse>>
      getOrganizationUserDetail(OrganizationUserDetailParams params) async {
    if (await networkInfo.isConnected) {
      return await _getOrganizationUserDetail(() {
        return remoteDataSource.getOrganizationUserDetail(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SingleOrganizationUserResponse>>
      _getOrganizationUserDetail(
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
  Future<Either<Failure, AdminModuleResponse>> getOrganizationUserAdminModules(
      NoParams params) async {
    if (await networkInfo.isConnected) {
      return await _getOrganizationUserAdminModules(() {
        return remoteDataSource.getOrganizationUserAdminModulesList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, AdminModuleResponse>> _getOrganizationUserAdminModules(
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
  Future<Either<Failure, CreateOrganizationUserResponse>>
      createOrganizationUser(CreateOrganizationUserParams params) async {
    if (await networkInfo.isConnected) {
      return await _createOrganizationUser(() {
        return remoteDataSource.creatOrganizationUserList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationUserResponse>>
      _createOrganizationUser(
    _CreateOrganizationUserDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateOrganizationUserResponse>>
      updateOrganizationUser(
          CreateOrganizationUserParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSource(() {
        return remoteDataSource.updateOrganizationUserData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationUserResponse>> _updateSource(
    _CreateOrganizationUserDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateOrganizationUserResponse>>
      deleteOrganizationUser(int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteOrganizationUser(() {
        return remoteDataSource.deleteOrganizationUserData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationUserResponse>>
      _deleteOrganizationUser(
    _CreateOrganizationUserDataSourceChooser getDataSource,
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


  Future<Either<Failure, ResentEmailResponse>>
  _resendOrganizationUserLoginEmail(
      _DataSourceChooserResentEmail getDataSource,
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
  Future<Either<Failure, ResentEmailResponse>> resentUserLoginEmail(int params) async {
      if (await networkInfo.isConnected) {
        return await _resendOrganizationUserLoginEmail(() {
          return remoteDataSource.resendOrgUserLoginEmail(params);
        });
      } else {
       
        return Left(NetworkFailure(networkErrorMessage));
      }
  }
}
