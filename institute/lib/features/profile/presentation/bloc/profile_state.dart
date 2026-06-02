part of 'profile_bloc.dart';

@immutable
sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}



class  ChangePasswordProgress extends ProfileState {
  List<Object> get props => [];
}

class ChangePasswordFailureState extends ProfileState {
  final Failure failure;
  ChangePasswordFailureState(this.failure);
}

 class GetProfileDataState extends ProfileState {
  final ProfileData details;
  GetProfileDataState(this.details);
}

class UpdateCuratorProfileDetailSuccess extends ProfileState {
  final SignupResponse response;
  UpdateCuratorProfileDetailSuccess(this.response);
}

class ChangePasswordSuccessState extends ProfileState {
}

class GetPrimaryUseOfAppSuccess extends ProfileState{
  final PrimaryUseOfAppResponse primaryUseOfAppResponse;
  GetPrimaryUseOfAppSuccess(this.primaryUseOfAppResponse);
}

class GetTeamMemberListSuccess extends ProfileState{
  final List<TeamMemberItems> teamMemberList;
  GetTeamMemberListSuccess(this.teamMemberList);
}

class SignoutSuccessState extends ProfileState {

}
class SettingUpdateSuccessState extends ProfileState {
  final SignupResponse response;
  SettingUpdateSuccessState(this.response);
}
class GetOrganizationSizeSuccess extends ProfileState{
  final CompanySizeData companySizeData;
  GetOrganizationSizeSuccess(this.companySizeData);

}
class GetOrganizationCollectionSizeSuccess extends ProfileState{
  final CollectionSizeData collectionSizeData;
  GetOrganizationCollectionSizeSuccess(this.collectionSizeData);
}
class GetYourRoleSuccess extends ProfileState{
  final YourRoleData yourRoleData;
  GetYourRoleSuccess(this.yourRoleData);
}

final class ProfileThemeChangeState extends ProfileState{
  final ThemeMode themeMode;
  ProfileThemeChangeState(this.themeMode);
}