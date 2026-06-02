import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/reset_password_response.dart';
import '../repositories/reset_password_repository.dart';



class ResetPasswordUseCase implements UseCase<ResetPasswordResponse, ResetPasswordParams> {
  final ResetPasswordRepository repository;
  ResetPasswordUseCase(this.repository);

  @override
  Future<Either<Failure, ResetPasswordResponse>> call(ResetPasswordParams params) async {
    return await repository.resetPassword(params);
  }
}


class ResetPasswordParams  extends Equatable{

  final String email;
  final String otp;
  final String newPassword;

  const ResetPasswordParams({
    required this.email,
    required this.otp,
    required this.newPassword,
  });


  Map<String, String> toJson() => {
    "email": email,
    "otp": otp,
    "newPassword": newPassword,
  };

  @override
  List<Object?> get props => [email,otp,newPassword];
}
