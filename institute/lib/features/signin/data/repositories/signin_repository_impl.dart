import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import '../../../../core/error/failures.dart';

import '../../../../core/network/network_info.dart';
import '../../domain/repositories/signin_repository.dart';
import '../../domain/use_cases/sign_in_usecase.dart';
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
  Future<Either<Failure, AuthenticationResponseModel>> signIn(
      SignInParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.signIn(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
