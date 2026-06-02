import 'package:dartz/dartz.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/featuers/verifyOtp/data/data_sources/local/verify_otp_local_data_source.dart';
import 'package:tmo/featuers/verifyOtp/data/data_sources/remote/verify_otp_remote_data_source.dart';
import 'package:tmo/featuers/verifyOtp/data/models/resend/resend_response_model.dart';
import 'package:tmo/featuers/verifyOtp/domain/repositories/verify_otp_repository.dart';
import 'package:tmo/featuers/verifyOtp/domain/use_cases/resend_otp_usecase.dart';
import 'package:tmo/featuers/verifyOtp/domain/use_cases/verify_otp_usecase.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../models/Consumer_verify_otp_response.dart';


typedef _DataSourceChooser = Future<ConsumerVerifyOtpResponse> Function();
typedef _DataSourceResendChooser = Future<ResendVerifyOtpResponseModel> Function();

class VerifyOtpRepositoryImpl implements  VerifyOtpRepository{

   final VerifyOtpRemoteDataSource remoteDataSource;
   final VerifyOtpLocalDataSource locatDataSource;
   final NetworkInfo networkInfo;
   VerifyOtpRepositoryImpl({required this.remoteDataSource, required this.locatDataSource,required this.networkInfo});

  @override
  Future<Either<Failure, ConsumerVerifyOtpResponse>> verifyOtp(VerifyOtpParams params) async{
    if (await networkInfo.isConnected) {
      return await _verifyOtp(() {
        return remoteDataSource.verifyOtp(params);
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

   Future<Either<Failure, ConsumerVerifyOtpResponse>> _verifyOtp(
       _DataSourceChooser getDataSource,
       ) async {
     if (await networkInfo.isConnected) {
       try {

 ;

         final remoteResponse = await getDataSource();
          final String token=remoteResponse.data!.accessToken!;
         print("Token repo----->$token");
          await locatDataSource.clearUserCache();
          await locatDataSource.clearCache();
          await  locatDataSource.saveToken(token);
         await locatDataSource.saveToken(remoteResponse.data!.accessToken!);
         await  locatDataSource.saveRefreshToken(remoteResponse.data!.refreshToken!);
         await locatDataSource.saveUser(remoteResponse.data!);
         return Right(remoteResponse);
       } on Failure catch (failure) {
         return Left(failure);
       }
     } else {
       return Left(NetworkFailure(networkErrorMessage));
     }
   }

  @override
  Future<Either<Failure, ResendVerifyOtpResponseModel>> resendOtp(ResendVerifyOtpParams params) async{
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.ResendOtp(params);
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


   Future<Either<Failure, ResendVerifyOtpResponseModel>> _authenticate(
       _DataSourceResendChooser getDataSource,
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


