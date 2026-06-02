import 'package:dartz/dartz.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/featuers/confirmOtp/data/models/resand_otp_response.dart';
import 'package:tmo/featuers/confirmOtp/domain/use_cases/confirm_otp_usecase.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/confirm_otp_repository.dart';
import '../data_sources/remote/confirm_otp_remote_data_source.dart';
import '../models/confrim_otp_response.dart';


typedef _DataSourceChooser = Future<ConfirmOtpResponse> Function();
typedef _ResendDataSourceChooser = Future<ResendOtpResponse> Function();

class ConfirmOtpRepositoryImpl implements  ConfirmOtpRepository{

   final ConfirmOtpRemoteDataSource remoteDataSource;
 //  final ConfirmOtpLocalDataSourceImpl locatDataSource;
   final NetworkInfo networkInfo;
   ConfirmOtpRepositoryImpl({required this.remoteDataSource, required this.networkInfo});


  @override
  Future<Either<Failure, ConfirmOtpResponse>> ConfirmOtp(ConfirmOtpParams params) async {
    if (await networkInfo.isConnected) {
      return await _ConfirmOtp(() {
        return remoteDataSource.confirmOtp(params);
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


   Future<Either<Failure, ConfirmOtpResponse>> _ConfirmOtp(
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
  Future<Either<Failure, ResendOtpResponse>> resendOtp(String email) async{
    if (await networkInfo.isConnected) {
      return await _resendOtp(() {
        return remoteDataSource.resendOtp(email);
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

   Future<Either<Failure, ResendOtpResponse>> _resendOtp(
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
