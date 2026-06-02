import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/organization_permission/Create_organization_permission_response.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/repositories/organization_permission_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteOrganizationPermissionUsecase
    implements
        UseCase<CreateOrganizationPermissionResponse,
            DeleteOrganizationPermissionParams> {
  final OrganizationPermissionRepository repository;
  DeleteOrganizationPermissionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationPermissionResponse>> call(
      DeleteOrganizationPermissionParams params) async {
    return await repository.deleteOrganizationPermission(params.deleteId);
  }
}

class DeleteOrganizationPermissionParams {
  final int deleteId;
  DeleteOrganizationPermissionParams({required this.deleteId});
}
