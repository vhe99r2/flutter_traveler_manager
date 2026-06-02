import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/Profile_summary_response.dart';
import '../repositories/profile_repository.dart';

class DeleteProfileSummaryUsecase implements UseCase<ProfileSummaryResponse, NoParams> {

  final ProfileRepository repository;

  DeleteProfileSummaryUsecase(this.repository);

  @override
  Future<Either<Failure, ProfileSummaryResponse>> call(NoParams params) {
    return repository.deleteProfileSummary();
  }
}

