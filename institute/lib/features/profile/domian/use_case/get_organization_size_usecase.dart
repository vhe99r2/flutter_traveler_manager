import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signup/data/models/companySize/CompanySizeData.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../signup/domain/repositories/signup_repository.dart';

class GetOrganizationSizeUsecase implements UseCase<CompanySizeData, NoParams> {
  final SignupRepository repository;
  GetOrganizationSizeUsecase(this.repository);

  @override
  Future<Either<Failure, CompanySizeData>> call(NoParams params) async {
    return await repository.getOrganizationSize();
  }
}
