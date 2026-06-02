import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../data/models/organization_dashboard/Organization_dashboard_response.dart';

abstract class OrganizationDashboardState extends Equatable {
  const OrganizationDashboardState();

  @override
  List<Object> get props => [];
}

class OrganizationDashboardInitial extends OrganizationDashboardState {}

final class OrganizationDashboardListLoading
    extends OrganizationDashboardState {}

final class OrganizationDashboardListSuccess
    extends OrganizationDashboardState {
  final OrganizationDashboardResponse response;
  const OrganizationDashboardListSuccess(this.response);
}

final class DeleteItemListSuccess extends OrganizationDashboardState {
  final SignupResponse response;
  const DeleteItemListSuccess(this.response);
}

final class OrganizationDashboardListFail extends OrganizationDashboardState {
  final Failure failure;
  const OrganizationDashboardListFail(this.failure);

  @override
  List<Object> get props => [failure];
}
