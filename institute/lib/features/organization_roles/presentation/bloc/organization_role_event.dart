import 'package:tmo_institution/features/organization_roles/domain/use_cases/create_organization_role_usecase.dart';

sealed class OrganizationRoleEvent {}

class OrganizationRoleGetDataEvent extends OrganizationRoleEvent {
  final bool loadMore;
  OrganizationRoleGetDataEvent({this.loadMore = false});
}


class OrganizationRoleDetailGetDataEvent extends OrganizationRoleEvent {
  OrganizationRoleDetailGetDataEvent();
}

class OrganizationRoleAdminModulesGetDataEvent extends OrganizationRoleEvent {
  OrganizationRoleAdminModulesGetDataEvent();
}

class CreateOrganizationRoleEvent extends OrganizationRoleEvent {
  final CreateOrganizationRoleParams params;
  CreateOrganizationRoleEvent(this.params);
}

class UpdateOrganizationRoleEvent extends OrganizationRoleEvent {
  final CreateOrganizationRoleParams params;
  final int updateId;
  UpdateOrganizationRoleEvent(this.params, this.updateId);
}

class DeleteOrganizationRoleEvent extends OrganizationRoleEvent {
  final int deleteId;
  DeleteOrganizationRoleEvent(this.deleteId);
}
