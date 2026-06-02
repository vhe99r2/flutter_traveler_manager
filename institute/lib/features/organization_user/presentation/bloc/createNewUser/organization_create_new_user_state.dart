import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDetailResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/organization_user/Create_organization_user_response.dart';

import '../../../data/models/OrganisationUserDataResponse.dart';
import '../../../data/models/resentEmail/resent_email_response.dart';

sealed class OrganizationCreateNewUserState {}

final class OrganizationCreateNewUserInitial extends OrganizationCreateNewUserState {}

final class OrganizationCreateNewUserLoading extends OrganizationCreateNewUserState {}

final class OrganizationCreateNewUserSuccess extends OrganizationCreateNewUserState {
  final SingleOrganizationUserResponse? response;
  OrganizationCreateNewUserSuccess(this.response);
}

final class OrganizationCreateUserDetailSuccess extends OrganizationCreateNewUserState {
  final SingleOrganizationUserResponse? response;
  OrganizationCreateUserDetailSuccess(this.response);
}

final class CreateOrganizationUserSuccess extends OrganizationCreateNewUserState {
  final CreateOrganizationUserData? createdData;

  CreateOrganizationUserSuccess(this.createdData);
}

final class OrganizationCreateUserAdminModulesSuccess extends OrganizationCreateNewUserState {
  final List<AdminModule>? response;
  OrganizationCreateUserAdminModulesSuccess(this.response);
}

final class UpadteOrganizationUserSuccess extends OrganizationCreateNewUserState {
  final CreateOrganizationUserData? updatedData;
  final int updateId;
  UpadteOrganizationUserSuccess(this.updatedData, this.updateId);
}

final class ResendOrgUserLoginEmailSuccess extends OrganizationCreateNewUserState{
  final ResentEmailResponse? response;
  ResendOrgUserLoginEmailSuccess(this.response);
}



final class OrganizationCreateNewUserFail extends OrganizationCreateNewUserState {
  final Failure failure;
  OrganizationCreateNewUserFail(this.failure);
  @override
  List<Object> get props => [failure];
}
