import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/me_profile/data/models/ProfileResponse.dart';
import 'package:tmo/featuers/me_profile/domain/repositories/me_profile_repository.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';


class GetProfileDataUsecase implements UseCase<ProfileResponse, NoParams> {
  final MeProfileRepository repository;
  GetProfileDataUsecase(this.repository);

  @override
  Future<Either<Failure, ProfileResponse>> call(NoParams params) async {
    return await repository.getProfileData();
  }
}

