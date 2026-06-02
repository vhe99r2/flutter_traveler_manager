import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

import '../../data/models/forgot_push_passcode_response.dart';
import '../use_cases/confirm_otp_usecase.dart';

abstract class ConfirmOtpRepository {
  Future<Either<Failure, ForgotPushPasscodeResponse>> ConfirmOtp(
      ConfirmOtpParams params);
  Future<Either<Failure, ForgotPushPasscodeResponse>> resendOtp(String email);
}
