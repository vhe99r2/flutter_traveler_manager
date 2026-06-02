import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signin/data/models/user/authentication_response_model.dart';

import '../../../../core/error/failures.dart';
import '../use_cases/sign_in_usecase.dart';

abstract class SignInRepository {
  Future<Either<Failure, AuthenticationResponseModel>> signIn(
      SignInParams params);
}
