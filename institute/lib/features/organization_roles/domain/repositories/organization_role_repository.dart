import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleDetailResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/organization_role/Create_organization_role_response.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/create_organization_role_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/get_organization_role_detail_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/get_organization_role_usecase.dart';
import '../../../../../core/error/failures.dart';

abstract class OrganizationRoleRepository {
  Future<Either<Failure, OrganizationRoleResponse>> getOrganizationRole(
      OrganizationRoleCommonListParams params);
  Future<Either<Failure, OrganizationRoleDetailResponse>>
      getOrganizationRoleDetail(OrganizationRoleDetailParams params);

  Future<Either<Failure, CreateOrganizationRoleResponse>>
      createOrganizationRole(CreateOrganizationRoleParams params);
  Future<Either<Failure, CreateOrganizationRoleResponse>>
      updateOrganizationRole(CreateOrganizationRoleParams params, int updateId);
  Future<Either<Failure, CreateOrganizationRoleResponse>>
      deleteOrganizationRole(int updateId);
}
