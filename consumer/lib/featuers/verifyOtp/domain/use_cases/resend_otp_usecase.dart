import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/featuers/confirmOtp/data/models/resand_otp_response.dart';
import 'package:tmo/featuers/verifyOtp/data/models/verify_otp_response.dart';
import 'package:tmo/featuers/verifyOtp/domain/repositories/verify_otp_repository.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/Consumer_verify_otp_response.dart';
import '../../data/models/resend/resend_response_model.dart';

class ResendOtpUseCase implements UseCase<ResendVerifyOtpResponseModel, ResendVerifyOtpParams> {
  final VerifyOtpRepository repository;
  ResendOtpUseCase(this.repository);

  @override
  Future<Either<Failure, ResendVerifyOtpResponseModel>> call(ResendVerifyOtpParams params) async {
    return await repository.resendOtp(params);
  }
}

class ResendVerifyOtpParams  extends Equatable{
  final String email;
  final String password;
  const ResendVerifyOtpParams({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    "email": email,
    "password": password,
  };

  @override
  List<Object?> get props => [email,password];
}
