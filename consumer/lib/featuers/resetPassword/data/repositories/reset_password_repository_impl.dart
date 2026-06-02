
import 'package:flutter/cupertino.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/resetPassword/domain/entities/reset_password_response.dart';
import 'package:tmo/featuers/resetPassword/domain/use_cases/Reset_password_usecase.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/reset_password_repository.dart';
import '../data_sources/remote/reset_password_remote_data_source.dart';



typedef _DataSourceChooser = Future<ResetPasswordResponse> Function();
class ResetPasswordRepositoryImpl implements ResetPasswordRepository {
  final ResetPasswordRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  ResetPasswordRepositoryImpl({ required this.remoteDataSource,required this.networkInfo});

  @override
  Future<Either<Failure, ResetPasswordResponse>> resetPassword(ResetPasswordParams params) async {

    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.resetPasswordSubmit(params);
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, ResetPasswordResponse>> _authenticate(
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







}