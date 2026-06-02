import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/forgot_password_response.dart';



abstract class ForgetPasswordRepository {
  Future<Either<Failure, ForgotPasswordResponse>> emailSubmit(String email);
  Future<Either<Failure, NoParams>> verifyOtp(String email,String otp);
}