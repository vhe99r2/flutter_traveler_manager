import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';


import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/confrim_otp_response.dart';
import '../../data/models/resand_otp_response.dart';
import '../repositories/confirm_otp_repository.dart';

class ResendOtpUsecase implements UseCase<ResendOtpResponse, String> {
  final ConfirmOtpRepository repository;
  ResendOtpUsecase(this.repository);

  @override
  Future<Either<Failure, ResendOtpResponse>> call(String email) async {
    return await repository.resendOtp(email);
  }
}


