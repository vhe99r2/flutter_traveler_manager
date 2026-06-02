part of 'organization_bloc.dart';

@immutable
sealed class OrganizationState {}

final class OrganizationInitialState extends OrganizationState {

}


final class GetOrganizationDataState extends OrganizationState {
  final OrganizationDetails details;
  GetOrganizationDataState(this.details);
}

class GetProfileDataState extends OrganizationState {
  final ProfileData details;
  GetProfileDataState(this.details);
}


class OrganizationDataFail extends  OrganizationState {
  final Failure failure;
  OrganizationDataFail(this.failure);
  @override
  List<Object> get props => [failure];
}