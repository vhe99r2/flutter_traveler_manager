import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/verifyOtp/data/models/newResponse/Verify_otp_organization_response.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/verify_otp_repository.dart';

class SendPushUseCase
    implements UseCase<VerifyOtpOrganizationResponse, SendAPushParams> {
  final VerifyOtpRepository repository;
  SendPushUseCase(this.repository);

  @override
  Future<Either<Failure, VerifyOtpOrganizationResponse>> call(
      SendAPushParams params) async {
    return await repository.sendPushNotification(params);
  }
}

class SendAPushParams extends Equatable {
  final String email;
  final String password;
  final String fcmToken;
  final String fcmDevice;


  const SendAPushParams({
    required this.email,
    required this.password,
    required this.fcmToken,
    required this.fcmDevice,
  });

  Map<String, dynamic> toJson() => {
        "email": email,
        "password": password,
      };

  @override
  List<Object?> get props => [email, password,fcmToken,fcmDevice];
}
