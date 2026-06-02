import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/confirmOtp/data/models/forgot_push_passcode_response.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/confirm_otp_repository.dart';

class ResendOtpUsecase implements UseCase<ForgotPushPasscodeResponse, String> {
  final ConfirmOtpRepository repository;
  ResendOtpUsecase(this.repository);

  @override
  Future<Either<Failure, ForgotPushPasscodeResponse>> call(String email) async {
    return await repository.resendOtp(email);
  }
}
