import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_roles/data/models/organization_role/Create_organization_role_response.dart';
import 'package:tmo_institution/features/organization_roles/domain/repositories/organization_role_repository.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/create_organization_role_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateOrganizationRoleUsecase
    implements
        UseCase<CreateOrganizationRoleResponse, UpdateOrganizationRoleParams> {
  final OrganizationRoleRepository repository;
  UpdateOrganizationRoleUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationRoleResponse>> call(
      UpdateOrganizationRoleParams params) async {
    return await repository.updateOrganizationRole(
        params.updatedData, params.updateId);
  }
}

class UpdateOrganizationRoleParams {
  final CreateOrganizationRoleParams updatedData;
  final int updateId;
  UpdateOrganizationRoleParams(
      {required this.updatedData, required this.updateId});
}
