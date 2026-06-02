import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/featuers/verifyOtp/data/models/verify_otp_response.dart';
import 'package:tmo/featuers/verifyOtp/domain/repositories/verify_otp_repository.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/Consumer_verify_otp_response.dart';

class VerifyOtpUseCase implements UseCase<ConsumerVerifyOtpResponse, VerifyOtpParams> {
  final VerifyOtpRepository repository;
  VerifyOtpUseCase(this.repository);

  @override
  Future<Either<Failure, ConsumerVerifyOtpResponse>> call(VerifyOtpParams params) async {
    return await repository.verifyOtp(params);
  }
}

class VerifyOtpParams  extends Equatable{

  final String email;
  final String passcode;

  const VerifyOtpParams({
    required this.email,
    required this.passcode,
  });


  Map<String, dynamic> toJson() => {
    "email": email,
    "passcode": passcode,
  };

  @override
  List<Object?> get props => [email,passcode];
}
