import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/signup/domain/entities/user/user.dart';
import 'package:tmo/featuers/signup/domain/repositories/signup_repository.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';





class GetCachedUserUseCase implements UseCase<User, NoParams> {
  final SignupRepository repository;
  GetCachedUserUseCase(this.repository);

  @override
  Future<Either<Failure, User>> call(NoParams params) async {
    return await repository.getCachedUser();
  }
}
