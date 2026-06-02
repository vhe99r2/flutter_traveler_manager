import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDetailResponse.dart';
import 'package:tmo_institution/features/organization_user/domain/repositories/organization_user_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/OrganisationUserDataResponse.dart';
import '../../data/models/resentEmail/resent_email_response.dart';

class ResendOganizationUserLoginEmailUsecase
    implements
        UseCase<ResentEmailResponse, int> {
  final OrganizationUserRepository repository;
  ResendOganizationUserLoginEmailUsecase(this.repository);

  @override
  Future<Either<Failure, ResentEmailResponse>> call(
      int params) async {
    return await repository.resentUserLoginEmail(params);
  }
}


