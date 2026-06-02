import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/features/verifyOtp/domain/use_cases/send_a_push_notification_usecase.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/verify_otp_repository.dart';
import '../../domain/use_cases/verify_otp_usecase.dart';
import '../data_sources/local/verify_otp_local_data_source.dart';
import '../data_sources/remote/verify_otp_remote_data_source.dart';
import '../models/newResponse/Verify_otp_organization_response.dart';

typedef _DataSourceChooser = Future<VerifyOtpOrganizationResponse> Function();

class VerifyOtpRepositoryImpl implements VerifyOtpRepository {
  final VerifyOtpRemoteDataSource remoteDataSource;
  final VerifyOtpLocalDataSource locatDataSource;
  final NetworkInfo networkInfo;
  VerifyOtpRepositoryImpl(
      {required this.remoteDataSource,
      required this.locatDataSource,
      required this.networkInfo});

  @override
  Future<Either<Failure, VerifyOtpOrganizationResponse>> verifyOtp(
      VerifyOtpParams params) async {
    if (await networkInfo.isConnected) {
      return await _verifyOtp(() {
        return remoteDataSource.verifyOtp(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, VerifyOtpOrganizationResponse>> _verifyOtp(
    _DataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        final String token = remoteResponse.data!.accessToken!;
        print("Token repo----->$token");
        await locatDataSource.saveToken(token);
        await locatDataSource
            .saveRefreshToken(remoteResponse.data!.refreshToken!);
        await locatDataSource
            .saveUser(remoteResponse.data!.organizationDetails!);
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, VerifyOtpOrganizationResponse>> sendPushNotification(
      SendAPushParams params) async {
    if (await networkInfo.isConnected) {
      return await _verifyOtp(() {
        return remoteDataSource.sendPushNotification(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
