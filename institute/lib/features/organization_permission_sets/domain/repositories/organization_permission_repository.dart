import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDetailResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/organization_permission/Create_organization_permission_response.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/create_organization_permission_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/get_organization_permission_detail_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/get_organization_permission_usecase.dart';
import '../../../../../core/error/failures.dart';

abstract class OrganizationPermissionRepository {
  Future<Either<Failure, OrganizationPermissionResponse>>
      getOrganizationPermission(OrganizationPermissionCommonListParams params);
  Future<Either<Failure, OrganizationPermissionDetailResponse>>
      getOrganizationPermissionDetail(
          OrganizationPermissionDetailParams params);
  Future<Either<Failure, AdminModuleResponse>>
      getOrganizationPermissionAdminModules(NoParams params);
  Future<Either<Failure, CreateOrganizationPermissionResponse>>
      createOrganizationPermission(CreateOrganizationPermissionParams params);
  Future<Either<Failure, CreateOrganizationPermissionResponse>>
      updateOrganizationPermission(
          CreateOrganizationPermissionParams params, int updateId);
  Future<Either<Failure, CreateOrganizationPermissionResponse>>
      deleteOrganizationPermission(int updateId);
}
