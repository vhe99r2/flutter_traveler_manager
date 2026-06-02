import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signup/data/models/yourRole/your_role_data.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/signup_repository.dart';

class GetYourRoleUsecase implements UseCase<YourRoleData, NoParams> {
  final SignupRepository repository;
  GetYourRoleUsecase(this.repository);

  @override
  Future<Either<Failure, YourRoleData>> call(NoParams params) async {
    return await repository.getYourRoll();
  }
}
