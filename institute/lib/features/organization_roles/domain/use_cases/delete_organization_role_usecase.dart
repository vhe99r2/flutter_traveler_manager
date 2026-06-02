import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_roles/data/models/organization_role/Create_organization_role_response.dart';
import 'package:tmo_institution/features/organization_roles/domain/repositories/organization_role_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteOrganizationRoleUsecase
    implements
        UseCase<CreateOrganizationRoleResponse, DeleteOrganizationRoleParams> {
  final OrganizationRoleRepository repository;
  DeleteOrganizationRoleUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationRoleResponse>> call(
      DeleteOrganizationRoleParams params) async {
    return await repository.deleteOrganizationRole(params.deleteId);
  }
}

class DeleteOrganizationRoleParams {
  final int deleteId;
  DeleteOrganizationRoleParams({required this.deleteId});
}
