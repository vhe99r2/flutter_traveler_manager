import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/signin/data/models/user/authentication_response_model.dart';

import '../../../../core/error/failures.dart';
import '../entities/user/user.dart';
import '../use_cases/sign_in_usecase.dart';

abstract class SignInRepository {
  Future<Either<Failure, AuthenticationResponseModel>> signIn(SignInParams params);
  Future<Either<Failure, User>> getCachedUser();
}
