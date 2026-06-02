import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import 'package:tmo/featuers/signup/domain/entities/user/user.dart';
import 'package:tmo/featuers/signup/domain/use_cases/consumer_sign_up_usecase.dart';
import 'package:tmo/featuers/verifyOtp/data/models/Consumer_verify_otp_response.dart';
import 'package:tmo/featuers/verifyOtp/data/models/verify_otp_response.dart';
import 'package:tmo/featuers/verifyOtp/domain/use_cases/resend_otp_usecase.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/resend/resend_response_model.dart';
import '../use_cases/verify_otp_usecase.dart';


abstract class VerifyOtpRepository {
  Future<Either<Failure, ConsumerVerifyOtpResponse>> verifyOtp(VerifyOtpParams params);
  Future<Either<Failure, ResendVerifyOtpResponseModel>> resendOtp(ResendVerifyOtpParams params);


}
