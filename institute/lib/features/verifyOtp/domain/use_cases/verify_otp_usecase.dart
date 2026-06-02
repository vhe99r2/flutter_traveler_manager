import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/newResponse/Verify_otp_organization_response.dart';
import '../repositories/verify_otp_repository.dart';

class VerifyOtpUseCase
    implements UseCase<VerifyOtpOrganizationResponse, VerifyOtpParams> {
  final VerifyOtpRepository repository;
  VerifyOtpUseCase(this.repository);

  @override
  Future<Either<Failure, VerifyOtpOrganizationResponse>> call(
      VerifyOtpParams params) async {
    return await repository.verifyOtp(params);
  }
}

class VerifyOtpParams extends Equatable {
  final String email;
  final String password;
  final String passcode;
  final String fcmToken ;

  const VerifyOtpParams({
    required this.email,
    required this.password,
    required this.passcode,
    required this.fcmToken
  });

  Map<String, dynamic> toJson() => {
        "email": email,
        "password": password,
        "passcode": passcode,
      };

  @override
  List<Object?> get props => [email, password, passcode,fcmToken];
}
