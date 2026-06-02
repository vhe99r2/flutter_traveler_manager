part of 'organization_bloc.dart';

@immutable
sealed class OrganizationState {}

final class OrganizationInitialState extends OrganizationState {

}


class OrganizationStateLoading extends OrganizationState {
  @override
  List<Object> get props => [];
}


final class GetOrganizationDataState extends OrganizationState {
  final ConsumerVerifyData details;
  GetOrganizationDataState(this.details);
}

final class GetUserProfileDataSuccessState extends OrganizationState {
  final ProfileData details;
  GetUserProfileDataSuccessState(this.details);
}

class OrganizationDataFail extends  OrganizationState {
  final Failure failure;
  OrganizationDataFail(this.failure);
  @override
  List<Object> get props => [failure];
}