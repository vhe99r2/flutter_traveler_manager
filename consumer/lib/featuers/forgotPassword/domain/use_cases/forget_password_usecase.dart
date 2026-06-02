import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/forgot_password_response.dart';
import '../repositories/forget_password_repository.dart';



class ForgetPasswordUseCase implements UseCase<ForgotPasswordResponse, String> {
  final ForgetPasswordRepository repository;
  ForgetPasswordUseCase(this.repository);

  @override
  Future<Either<Failure, ForgotPasswordResponse>> call(String email) async {
    return await repository.emailSubmit(email);
  }
}