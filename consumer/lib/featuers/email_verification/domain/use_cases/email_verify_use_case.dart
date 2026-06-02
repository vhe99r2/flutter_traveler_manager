
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/email_verify_response_model.dart';
import '../repositories/email_verify_repository.dart';

class EmailVerifyUseCase implements UseCase<EmailVerifyResponseModel, String> {
  final EmailVerifyRepository repository;
  EmailVerifyUseCase(this.repository);

  @override
  Future<Either<Failure, EmailVerifyResponseModel>> call(String email) async {
    return await repository.emailVerification(email);
  }
}