import 'package:tmo_institution/features/organization_user/domain/use_cases/create_organization_user_usecase.dart';

sealed class OrganizationCreateNewUserEvent {}

class OrganizationUserGetDataEvent extends OrganizationCreateNewUserEvent {
  OrganizationUserGetDataEvent();
}

class OrganizationUserDetailGetDataEvent extends OrganizationCreateNewUserEvent {
  OrganizationUserDetailGetDataEvent();
}

class OrganizationUserAdminModulesGetDataEvent extends OrganizationCreateNewUserEvent {
  OrganizationUserAdminModulesGetDataEvent();
}

class CreateOrganizationUserEvent extends OrganizationCreateNewUserEvent {
  final CreateOrganizationUserParams params;
  CreateOrganizationUserEvent(this.params);
}

class UpdateOrganizationUserEvent extends OrganizationCreateNewUserEvent {
  final CreateOrganizationUserParams params;
  final int updateId;
  UpdateOrganizationUserEvent(this.params, this.updateId);
}

class ResendOrgUserLoginEmailEvent extends OrganizationCreateNewUserEvent {
  final int userId;
  ResendOrgUserLoginEmailEvent(this.userId);
}


