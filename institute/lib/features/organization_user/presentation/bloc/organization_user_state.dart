import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDetailResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/organization_user/Create_organization_user_response.dart';

sealed class OrganizationUserState {}

final class OrganizationUserInitial extends OrganizationUserState {}

final class OrganizationUserLoading extends OrganizationUserState {}

final class OrganizationUserSuccess extends OrganizationUserState {
  final List<OrganizationUserItem>? response;
  OrganizationUserSuccess(this.response);
}

final class OrganizationUserDetailSuccess extends OrganizationUserState {
  final OrganizationUserDetaildata? response;
  OrganizationUserDetailSuccess(this.response);
}
final class CheckAccessPlanSuccess extends OrganizationUserState {
  final bool isActive;
   CheckAccessPlanSuccess(this.isActive);
}

final class OrganizationUserAdminModulesSuccess extends OrganizationUserState {
  final List<AdminModule>? response;
  OrganizationUserAdminModulesSuccess(this.response);
}





final class DeleteOrganizationUserSuccess extends OrganizationUserState {
  final int deleteId;

  DeleteOrganizationUserSuccess(this.deleteId);
}

final class OrganizationUserFail extends OrganizationUserState {
  final Failure failure;
  OrganizationUserFail(this.failure);
  @override
  List<Object> get props => [failure];
}
class UpadteOrganizationUserSuccess extends OrganizationUserState {
  final CreateOrganizationUserData updatedData;
  final int updatedId;

   UpadteOrganizationUserSuccess(this.updatedData, this.updatedId);

  @override
  List<Object> get props => [updatedData, updatedId];
}