import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../signup/data/models/primaryUseOfApp/primary_use_of_app_response.dart';
import '../../../signup/domain/repositories/signup_repository.dart';

class GetPrimaryUseOfAppUsecase
    implements UseCase<PrimaryUseOfAppResponse, NoParams> {
  final SignupRepository repository;
  GetPrimaryUseOfAppUsecase(this.repository);

  @override
  Future<Either<Failure, PrimaryUseOfAppResponse>> call(NoParams params) async {
    return await repository.getPrimaryUseOfApp();
  }
}
