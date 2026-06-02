import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/me_profile/domain/repositories/me_profile_repository.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../verifyOtp/data/models/newResponse/OrganizationDetails.dart';

class LocalOrganizationDataUseCase
    implements UseCase<OrganizationDetails, NoParams> {
  final MeProfileRepository repository;
  LocalOrganizationDataUseCase(this.repository);

  @override
  Future<Either<Failure, OrganizationDetails>> call(NoParams params) async {
    return await repository.getOrganizationDetail();
  }
}
