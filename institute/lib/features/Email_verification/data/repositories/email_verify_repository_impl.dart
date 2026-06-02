import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/Email_verification/data/models/email_verify_response_model.dart';
import 'package:tmo_institution/features/Email_verification/domain/repositories/email_verify_repository.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/network/network_info.dart';
import '../data_sources/remote/email_verify_remote_data_source.dart';
import '../models/resend_email_response_model.dart';

typedef _DataSourceChooser = Future<EmailVerifyResponseModel> Function();
typedef _DataSourceResendEmailChooser = Future<ResendEmailResponseModel> Function();
class EmailVerifyRepositoryImpl implements EmailVerifyRepository {
  final EmailVerifyRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  EmailVerifyRepositoryImpl({ required this.remoteDataSource,required this.networkInfo});

  Future<Either<Failure, EmailVerifyResponseModel>> _authenticate(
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
  Future<Either<Failure, EmailVerifyResponseModel>> emailVerification(String email)async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.emailVerify(email);
      });
    }  else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, ResendEmailResponseModel>> resendEmail(String email) async {
    if (await networkInfo.isConnected) {
      return await _resendEmail(() {
        return remoteDataSource.resendEmail(email);
      });
    }  else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }

  }

  Future<Either<Failure, ResendEmailResponseModel>> _resendEmail(
      _DataSourceResendEmailChooser getDataSource,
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