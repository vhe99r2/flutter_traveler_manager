import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/forgot_push_passcode_response.dart';
import '../repositories/confirm_otp_repository.dart';

class ConfirmOtpUsecase
    implements UseCase<ForgotPushPasscodeResponse, ConfirmOtpParams> {
  final ConfirmOtpRepository repository;
  ConfirmOtpUsecase(this.repository);

  @override
  Future<Either<Failure, ForgotPushPasscodeResponse>> call(
      ConfirmOtpParams params) async {
    return await repository.ConfirmOtp(params);
  }
}

class ConfirmOtpParams extends Equatable {
  final String email;
  final String passcode;

  const ConfirmOtpParams({
    required this.email,
    required this.passcode,
  });

  Map<String, dynamic> toJson() => {
        "email": email,
        "passcode": passcode,
      };

  @override
  List<Object?> get props => [email, passcode];
}
