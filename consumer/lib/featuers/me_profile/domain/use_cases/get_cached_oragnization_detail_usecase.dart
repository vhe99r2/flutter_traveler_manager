import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../verifyOtp/data/models/ConsumerVerifyData.dart';
import '../repositories/me_profile_repository.dart';



class LocalOrganizationDataUseCase implements UseCase<ConsumerVerifyData, NoParams> {
  final MeProfileRepository repository;
  LocalOrganizationDataUseCase(this.repository);

  @override
  Future<Either<Failure, ConsumerVerifyData>> call(NoParams params) async {
    return await repository.getOrganizationDetail();
  }
}
