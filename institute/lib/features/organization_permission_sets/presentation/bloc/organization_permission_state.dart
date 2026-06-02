part of 'organization_permission_bloc.dart';

@immutable
sealed class OrganizationPermissionState {}

final class OrganizationPermissionInitial extends OrganizationPermissionState {}

final class OrganizationPermissionLoading extends OrganizationPermissionState {}

final class OrganizationPermissionSuccess extends OrganizationPermissionState {
  final List<OrganizationPermissionDataItems>? response;
  OrganizationPermissionSuccess(this.response);
}

final class OrganizationPermissionDetailSuccess
    extends OrganizationPermissionState {
  final OrganizationPermissionDetaildata? response;
  OrganizationPermissionDetailSuccess(this.response);
}

final class OrganizationPermissionAdminModulesSuccess
    extends OrganizationPermissionState {
  final List<AdminModule>? response;
  OrganizationPermissionAdminModulesSuccess(this.response);
}

final class CreateOrganizationPermissionSuccess
    extends OrganizationPermissionState {
  final OrganizationPermissionDataItems createdData;
  CreateOrganizationPermissionSuccess(this.createdData);
}

final class UpadteOrganizationPermissionSuccess
    extends OrganizationPermissionState {
  final OrganizationPermissionDataItems updatedData;
  final int updateId;
  UpadteOrganizationPermissionSuccess(this.updatedData, this.updateId);
}

final class DeleteOrganizationPermissionSuccess
    extends OrganizationPermissionState {
  final int deleteId;

  DeleteOrganizationPermissionSuccess(this.deleteId);
}

final class OrganizationPermissionFail extends OrganizationPermissionState {
  final Failure failure;
  OrganizationPermissionFail(this.failure);
  @override
  List<Object> get props => [failure];
}
