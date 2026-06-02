
import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/profile/data/models/ProfileDataResponse.dart';

import '../repositories/profile_repository.dart';

class GetCuratorProfileDetailUsecase implements UseCase<ProfileDataResponse, NoParams>{
  final ProfileRepository repository;
  GetCuratorProfileDetailUsecase(this.repository);
  @override
  Future<Either<Failure, ProfileDataResponse>> call(NoParams params) async{
    return await repository.getProfileData();
  }
}