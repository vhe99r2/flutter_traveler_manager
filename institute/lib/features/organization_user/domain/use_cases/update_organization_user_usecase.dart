import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_user/data/models/organization_user/Create_organization_user_response.dart';
import 'package:tmo_institution/features/organization_user/domain/repositories/organization_user_repository.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/create_organization_user_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateOrganizationUserUsecase
    implements
        UseCase<CreateOrganizationUserResponse, UpdateOrganizationUserParams> {
  final OrganizationUserRepository repository;
  UpdateOrganizationUserUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationUserResponse>> call(
      UpdateOrganizationUserParams params) async {
    return await repository.updateOrganizationUser(
        params.updatedData, params.updateId);
  }
}

class UpdateOrganizationUserParams {
  final CreateOrganizationUserParams updatedData;
  final int updateId;
  UpdateOrganizationUserParams(
      {required this.updatedData, required this.updateId});
}
