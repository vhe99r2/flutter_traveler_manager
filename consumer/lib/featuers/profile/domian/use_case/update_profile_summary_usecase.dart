import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/Profile_summary_response.dart';
import '../repositories/profile_repository.dart';

class UpdateProfileSummaryUsecase implements UseCase<ProfileSummaryResponse, String> {

  final ProfileRepository repository;

  UpdateProfileSummaryUsecase(this.repository);

  @override
  Future<Either<Failure, ProfileSummaryResponse>> call(String params) {
    return repository.updateProfileSummary(params);
  }
}

