import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/organization_permission/Create_organization_permission_response.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/repositories/organization_permission_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class CreateOrganizationPermissionUsecase
    implements
        UseCase<CreateOrganizationPermissionResponse,
            CreateOrganizationPermissionParams> {
  final OrganizationPermissionRepository repository;
  CreateOrganizationPermissionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationPermissionResponse>> call(
      CreateOrganizationPermissionParams params) async {
    return await repository.createOrganizationPermission(params);
  }
}

class CreateOrganizationPermissionParams extends Equatable {
  final String name;
  final String description;
  final List<Map<String, dynamic>> modulePermissions;

  const CreateOrganizationPermissionParams({
    required this.name,
    required this.description,
    required this.modulePermissions,
  });

  Map<String, dynamic> toJson() => {
        "name": name,
        "description": description,
        "module_permissions": modulePermissions,
      };

  @override
  List<Object?> get props => [name, description, modulePermissions];
}
