import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/confirmOtp/data/models/resand_otp_response.dart';
import '../../../../core/error/failures.dart';

import '../../data/models/confrim_otp_response.dart';
import '../use_cases/confirm_otp_usecase.dart';



abstract class ConfirmOtpRepository {
  Future<Either<Failure, ConfirmOtpResponse>> ConfirmOtp(ConfirmOtpParams params);
  Future<Either<Failure, ResendOtpResponse>> resendOtp(String email);
}
