part of 'profile_bloc.dart';

@immutable
sealed class ProfileEvent {}

class ChangePasswordEvent extends ProfileEvent {
  final String oldPassword;
  final String newPassword;
  ChangePasswordEvent({required this.oldPassword,required this.newPassword});
}

class GetOrganizationDataEvent extends ProfileEvent {

}


class UpdateCuratorProfile extends ProfileEvent {
  final ProfileUpdateParams params;
  UpdateCuratorProfile(this.params);
}

class SignoutEvent extends ProfileEvent {

}
class DeleteAccountEvent extends ProfileEvent {

}
class UpdateSettingDetailEvent extends ProfileEvent {
  final PersonalSettingParams param;
  UpdateSettingDetailEvent(this.param);
}
class GetPrimaryUseOfApp extends ProfileEvent {}
class GetOrganizationSize extends ProfileEvent {}
class GetOrganizationCollectionSize extends ProfileEvent {}
class GetYourRole extends ProfileEvent {}
class GetTeamMemberEvent extends ProfileEvent {}

class ProfileChangeTheme extends ProfileEvent {
  final ThemeMode themeMode;
  ProfileChangeTheme(this.themeMode);
}

class ProfileLoadTheme extends ProfileEvent {}