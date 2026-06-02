import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/organization_permission/Create_organization_permission_response.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/repositories/organization_permission_repository.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/create_organization_permission_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateOrganizationPermissionUsecase
    implements
        UseCase<CreateOrganizationPermissionResponse,
            UpdateOrganizationPermissionParams> {
  final OrganizationPermissionRepository repository;
  UpdateOrganizationPermissionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationPermissionResponse>> call(
      UpdateOrganizationPermissionParams params) async {
    return await repository.updateOrganizationPermission(
        params.updatedData, params.updateId);
  }
}

class UpdateOrganizationPermissionParams {
  final CreateOrganizationPermissionParams updatedData;
  final int updateId;
  UpdateOrganizationPermissionParams(
      {required this.updatedData, required this.updateId});
}
