import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/verifyOtp/domain/use_cases/send_a_push_notification_usecase.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/newResponse/Verify_otp_organization_response.dart';
import '../use_cases/verify_otp_usecase.dart';

abstract class VerifyOtpRepository {
  Future<Either<Failure, VerifyOtpOrganizationResponse>> verifyOtp(
      VerifyOtpParams params);
  Future<Either<Failure, VerifyOtpOrganizationResponse>> sendPushNotification(
      SendAPushParams params);
}
