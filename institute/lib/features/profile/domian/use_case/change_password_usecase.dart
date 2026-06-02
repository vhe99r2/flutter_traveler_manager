import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/profile/domian/repositories/profile_repository.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';

class ChangePasswordUsecase implements UseCase<void, ChangePasswordParams> {

  final ProfileRepository repository;

  ChangePasswordUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(ChangePasswordParams params) {
    return repository.ChangePassword(params);
  }
}

class ChangePasswordParams  {
  final String newPassword;
  final String oldPassword;
  const ChangePasswordParams(this.newPassword, this.oldPassword);
}