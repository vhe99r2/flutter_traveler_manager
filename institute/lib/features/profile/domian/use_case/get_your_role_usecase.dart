import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signup/data/models/yourRole/your_role_data.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../signup/domain/repositories/signup_repository.dart';
import '../repositories/profile_repository.dart';

class GetYourAdminRoleUsecase implements UseCase<YourRoleData, NoParams> {
  final ProfileRepository repository;
  GetYourAdminRoleUsecase(this.repository);

  @override
  Future<Either<Failure, YourRoleData>> call(NoParams params) async {
    return await repository.getYourRoll();
  }
}
