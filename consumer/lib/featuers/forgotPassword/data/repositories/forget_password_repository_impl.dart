
import 'package:flutter/cupertino.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/forgotPassword/data/data_sources/remote/forget_password_remote_data_source.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/forget_password_repository.dart';
import '../models/forgot_password_response.dart';

typedef _DataSourceChooser = Future<ForgotPasswordResponse> Function();
class ForgetPasswordRepositoryImpl implements ForgetPasswordRepository {
  final ForgetPasswordRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  ForgetPasswordRepositoryImpl({ required this.remoteDataSource,required this.networkInfo});

  @override
  Future<Either<Failure, ForgotPasswordResponse>> emailSubmit(String email) async {

    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.emailSubmit(email);
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, ForgotPasswordResponse>> _authenticate(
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
  Future<Either<Failure, NoParams>> verifyOtp(String email, String otp) async{
    if (await networkInfo.isConnected) {
      try {
      //  await remoteDataSource.verifyOtp(email,otp);
        return Right(NoParams());
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(unKnowErrorMessage));
    }
  }
}