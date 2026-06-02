part of 'organization_dashboard_bloc.dart';

abstract class OrganizationDashboardEvent extends Equatable {
  const OrganizationDashboardEvent();
  @override
  List<Object> get props => [];
}

class OrganizationDashboardListGetDataEvent extends OrganizationDashboardEvent {
  final String filterBy; // Add this parameter
  const OrganizationDashboardListGetDataEvent({required this.filterBy});
}

class OrganizationDashboardDeleteDataEvent extends OrganizationDashboardEvent {
  final String id;
  const OrganizationDashboardDeleteDataEvent(this.id);
}
