import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/confirm_otp_repository.dart';
import '../../domain/use_cases/confirm_otp_usecase.dart';
import '../data_sources/remote/confirm_otp_remote_data_source.dart';
import '../models/forgot_push_passcode_response.dart';

typedef _DataSourceChooser = Future<ForgotPushPasscodeResponse> Function();
typedef _ResendDataSourceChooser = Future<ForgotPushPasscodeResponse>
    Function();

class ConfirmOtpRepositoryImpl implements ConfirmOtpRepository {
  final ConfirmOtpRemoteDataSource remoteDataSource;
  //  final ConfirmOtpLocalDataSourceImpl locatDataSource;
  final NetworkInfo networkInfo;
  ConfirmOtpRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, ForgotPushPasscodeResponse>> ConfirmOtp(
      ConfirmOtpParams params) async {
    if (await networkInfo.isConnected) {
      return await _ConfirmOtp(() {
        return remoteDataSource.confirmOtp(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, ForgotPushPasscodeResponse>> _ConfirmOtp(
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
  Future<Either<Failure, ForgotPushPasscodeResponse>> resendOtp(
      String email) async {
    if (await networkInfo.isConnected) {
      return await _resendOtp(() {
        return remoteDataSource.resendOtp(email);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, ForgotPushPasscodeResponse>> _resendOtp(
    _ResendDataSourceChooser getDataSource,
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
