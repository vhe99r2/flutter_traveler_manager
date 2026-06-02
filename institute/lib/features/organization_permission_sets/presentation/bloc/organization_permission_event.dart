part of 'organization_permission_bloc.dart';

@immutable
sealed class OrganizationPermissionEvent {}

class OrganizationPermissionGetDataEvent extends OrganizationPermissionEvent {
  OrganizationPermissionGetDataEvent();
}

class OrganizationPermissionDetailGetDataEvent
    extends OrganizationPermissionEvent {
  OrganizationPermissionDetailGetDataEvent();
}

class OrganizationPermissionAdminModulesGetDataEvent
    extends OrganizationPermissionEvent {
  OrganizationPermissionAdminModulesGetDataEvent();
}

class CreateOrganizationPermissionEvent extends OrganizationPermissionEvent {
  final CreateOrganizationPermissionParams params;
  CreateOrganizationPermissionEvent(this.params);
}

class UpdateOrganizationPermissionEvent extends OrganizationPermissionEvent {
  final CreateOrganizationPermissionParams params;
  final int updateId;
  UpdateOrganizationPermissionEvent(this.params, this.updateId);
}

class DeleteOrganizationPermissionEvent extends OrganizationPermissionEvent {
  final int deleteId;
  DeleteOrganizationPermissionEvent(this.deleteId);
}
