import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/features/signup/data/models/collectionSize/CollectionSizeData.dart';
import 'package:tmo_institution/features/signup/data/models/collectionSize/Collection_size_response.dart';
import 'package:tmo_institution/features/signup/data/models/companySize/CompanySizeData.dart';
import 'package:tmo_institution/features/signup/data/models/companySize/CompanySizeResponse.dart';
import 'package:tmo_institution/features/signup/data/models/primaryUseOfApp/primary_use_of_app_response.dart';
import 'package:tmo_institution/features/signup/data/models/yourRole/your_role_data.dart';
import 'package:tmo_institution/features/signup/data/models/yourRole/your_role_response.dart';
import 'package:tmo_institution/features/signup/domain/entities/user/user.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/repositories/signup_repository.dart';
import '../../domain/use_cases/get_organization_types_usecase.dart';
import '../data_sources/local/signup_local_data_source.dart';
import '../data_sources/remote/signup_remote_data_source.dart';
import '../models/organizationTypes/organization_types_response.dart';
import '../models/user/signup_response.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _PrimaryDataSourceChooser = Future<PrimaryUseOfAppResponse> Function();
typedef _OrganizationSizeDataSourceChooser = Future<CompanySizeResponse>
    Function();
typedef _CollectionSizeDataSourceChooser = Future<CollectionSizeResponse>
    Function();
typedef _YoreRoleDataSourceChooser = Future<YourRoleResponse> Function();
typedef _orgTypesDataSourceChooser = Future<OrganizationTypesResponse> Function();

class SignupRepositoryImpl implements SignupRepository {
  final SignupRemoteDataSource remoteDataSource;
  final SignupLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  SignupRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, SignupResponse>> signup(params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.signUp(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, User>> getCachedUser() async {
    try {
      final user = await localDataSource.getUser();
      return Right(user as User);
    } on CacheFailure {
      return Left(CacheFailure());
    }
  }

  Future<Either<Failure, SignupResponse>> _authenticate(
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
  Future<Either<Failure, CollectionSizeData>>
      getOrganizationCollectionSize() async {
    if (await networkInfo.isConnected) {
      return await _organizationCollectionSize(() {
        return remoteDataSource.getCollectionSize();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CollectionSizeData>> _organizationCollectionSize(
    _CollectionSizeDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
        return Right(remoteResponse.data!);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, CompanySizeData>> getOrganizationSize() async {
    if (await networkInfo.isConnected) {
      return await _organizationSize(() {
        return remoteDataSource.getCompanySize();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CompanySizeData>> _organizationSize(
    _OrganizationSizeDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
        return Right(remoteResponse.data!);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, PrimaryUseOfAppResponse>> getPrimaryUseOfApp() async {
    if (await networkInfo.isConnected) {
      return await _primaryUseOfData(() {
        return remoteDataSource.getPrimaryUseOfApp();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, PrimaryUseOfAppResponse>> _primaryUseOfData(
    _PrimaryDataSourceChooser getDataSource,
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
  Future<Either<Failure, YourRoleData>> getYourRoll() async {
    if (await networkInfo.isConnected) {
      return await _yourRole(() {
        return remoteDataSource.getYourRole();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, YourRoleData>> _yourRole(
    _YoreRoleDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse.data!);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, OrganizationTypesResponse>> getOrganizationTypes(NoParams params) async{
    if (await networkInfo.isConnected) {
      return await _organizationTypes(() {
        return remoteDataSource.getOrganizationTypes(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, OrganizationTypesResponse>> _organizationTypes(
      _orgTypesDataSourceChooser getDataSource,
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
