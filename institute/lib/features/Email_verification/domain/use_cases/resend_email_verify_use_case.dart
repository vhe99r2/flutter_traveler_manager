import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/resend_email_response_model.dart';
import '../repositories/email_verify_repository.dart';

class ResendEmailVerifyUseCase
    implements UseCase<ResendEmailResponseModel, String> {
  final EmailVerifyRepository repository;
  ResendEmailVerifyUseCase(this.repository);

  @override
  Future<Either<Failure, ResendEmailResponseModel>> call(String email) async {
    return await repository.resendEmail(email);
  }
}
