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
class GetSitePreferenceEvent extends ProfileEvent {

}

class SignoutEvent extends ProfileEvent {

}

class DeleteAccountEvent extends ProfileEvent {

}
class GetProfileSummaryEvent extends ProfileEvent {

}
class UpdateProfileSummaryEvent extends ProfileEvent {
final String prams;
UpdateProfileSummaryEvent(this.prams);
}
class DeleteProfileSummaryEvent extends ProfileEvent {

}

class UpdateProfileDetailEvent extends ProfileEvent{
  final ProfileUpdateParams param;
  UpdateProfileDetailEvent(this.param);
}

class ProfileChangeTheme extends ProfileEvent {
  final ThemeMode themeMode;
  ProfileChangeTheme(this.themeMode);
}

class ProfileLoadTheme extends ProfileEvent {}
class GetLanguagesEvent extends ProfileEvent {}