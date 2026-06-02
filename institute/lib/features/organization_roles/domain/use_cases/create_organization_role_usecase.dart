import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_roles/data/models/organization_role/Create_organization_role_response.dart';
import 'package:tmo_institution/features/organization_roles/domain/repositories/organization_role_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class CreateOrganizationRoleUsecase
    implements
        UseCase<CreateOrganizationRoleResponse, CreateOrganizationRoleParams> {
  final OrganizationRoleRepository repository;
  CreateOrganizationRoleUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationRoleResponse>> call(
      CreateOrganizationRoleParams params) async {
    return await repository.createOrganizationRole(params);
  }
}

class CreateOrganizationRoleParams extends Equatable {
  final String name;
  final String description;
  final int organizationMemberRoleId;

  const CreateOrganizationRoleParams({
    required this.name,
    required this.description,
    required this.organizationMemberRoleId,
  });

  Map<String, dynamic> toJson() => {
        "name": name,
        "description": description,
        "organization_member_role_id": organizationMemberRoleId,
      };

  @override
  List<Object?> get props => [name, description, organizationMemberRoleId];
}
