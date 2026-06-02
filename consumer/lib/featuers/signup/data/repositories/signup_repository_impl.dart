import 'package:dartz/dartz.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/signup/data/models/sitePreference/SitePreferenceResponse.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import 'package:tmo/featuers/signup/domain/entities/user/user.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/signup_repository.dart';
import '../data_sources/local/signup_local_data_source.dart';
import '../data_sources/remote/signup_remote_data_source.dart';
import '../models/Language/lang_model.dart';
import '../models/user/authentication_response_model.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();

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
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
  }
  }

  @override
  Future<Either<Failure, User>> getCachedUser() async {
    try {
      final user = await localDataSource.getUser();
      return Right(user);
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
      return Left(NetworkFailure("No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, SitePreferenceResponse>> getSitePreference() async{
    if (await networkInfo.isConnected) {
    try {
      final remoteResponse = await remoteDataSource.getSitePreference();
      return Right(remoteResponse);
    } on Failure catch (failure) {
      return Left(failure);
    }
  }else{
      return Left(NetworkFailure("No internet connection. Please check your Wi-Fi or network and try again."));
    }

  }

  @override
  Future<Either<Failure, List<LanguageDataItems>>> getLanguages() async {
    if (await networkInfo.isConnected) {
      try {
        final languages = await remoteDataSource.getLanguages();
        return Right(languages);
      } on ServerException catch (e) {
        return Left(ServerFailure('Failed to load languages'));
      } on Exception catch (e) {
        return Left(ServerFailure(e.toString()));
      }
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
