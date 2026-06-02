import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/email_verify_response_model.dart';
import '../../data/models/resend_email_response_model.dart';

abstract class EmailVerifyRepository {
  Future<Either<Failure, EmailVerifyResponseModel>> emailVerification(String email);
  Future<Either<Failure, ResendEmailResponseModel>> resendEmail(String email);

}