import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleDetailResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/new/OrganizationRoleDataItems.dart';

import '../../data/models/organization_role/Create_organization_role_response.dart';

sealed class OrganizationRoleState {}

final class OrganizationRoleInitial extends OrganizationRoleState {}

final class OrganizationRoleLoading extends OrganizationRoleState {}

final class OrganizationRoleSuccess extends OrganizationRoleState {
  final List<OrganizationRoleDataItems>? response;
  OrganizationRoleSuccess(this.response);
}

final class OrganizationRoleDetailSuccess extends OrganizationRoleState {
  final OrganizationRoleDetailData? response;
  OrganizationRoleDetailSuccess(this.response);
}

final class OrganizationRoleAdminModulesSuccess extends OrganizationRoleState {
  final List<AdminModule>? response;
  OrganizationRoleAdminModulesSuccess(this.response);
}

final class CreateOrganizationRoleSuccess extends OrganizationRoleState {
  final OrganizationRoleItem createdData;
  CreateOrganizationRoleSuccess(this.createdData);
}

final class UpadteOrganizationRoleSuccess extends OrganizationRoleState {
  final OrganizationRoleItem updatedData;
  final int updateId;
  UpadteOrganizationRoleSuccess(this.updatedData, this.updateId);
}

final class DeleteOrganizationRoleSuccess extends OrganizationRoleState {
  final int deleteId;

  DeleteOrganizationRoleSuccess(this.deleteId);
}

final class OrganizationRoleFail extends OrganizationRoleState {
  final Failure failure;
  OrganizationRoleFail(this.failure);
  @override
  List<Object> get props => [failure];
}
