import 'package:dartz/dartz.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/signin/domain/entities/user/user.dart';
import 'package:tmo/featuers/signin/domain/use_cases/sign_in_usecase.dart';
import '../../../../core/error/failures.dart';

import '../../../../core/network/network_info.dart';
import '../../domain/repositories/signin_repository.dart';
import '../data_sources/local/signin_local_data_source.dart';

import '../data_sources/remote/signin_remote_data_source.dart';
import '../models/user/authentication_response_model.dart';

typedef _DataSourceChooser = Future<AuthenticationResponseModel> Function();

class SignInRepositoryImpl implements SignInRepository {
  final SignInRemoteDataSource remoteDataSource;
  final SignInLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  SignInRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  // @override
  // Future<Either<Failure, AuthenticationResponseModel>> signIn(params) async {
  //   if (await networkInfo.isConnected) {
  //     return await _authenticate(() {
  //       return remoteDataSource.signIn(params);
  //     });
  //   }  else {
  //     print("No internet available");
  // return Left(NetworkFailure(networkErrorMessage));
  // }
  // }



  @override
  Future<Either<Failure, User>> getCachedUser() async {
    try {
      final user = await localDataSource.getUser();
      return Right(user);
    } on CacheFailure {
      return Left(CacheFailure());
    }
  }



  Future<Either<Failure, AuthenticationResponseModel>> _authenticate(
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
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, AuthenticationResponseModel>> signIn(SignInParams params) async {
      if (await networkInfo.isConnected) {
        return await _authenticate(() {
          return remoteDataSource.signIn(params);
        });
      }  else {
        print("No internet available");
    return Left(NetworkFailure(networkErrorMessage));
    }
  }

}
