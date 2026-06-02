import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/reset_password_response.dart';
import '../use_cases/Reset_password_usecase.dart';



abstract class ResetPasswordRepository {
  Future<Either<Failure, ResetPasswordResponse>> resetPassword(ResetPasswordParams params);
}