import 'package:dartz/dartz.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/signup/data/models/sitePreference/SitePreferenceResponse.dart';

import '../../../../core/error/failures.dart';
import '../repositories/signup_repository.dart';

class GetSitePreferenceUseCase implements UseCase<SitePreferenceResponse, NoParams> {
  final SignupRepository repository;

  GetSitePreferenceUseCase(this.repository);

  @override
  Future<Either<Failure, SitePreferenceResponse>> call(NoParams params) async {
    return await repository.getSitePreference();
  }
}