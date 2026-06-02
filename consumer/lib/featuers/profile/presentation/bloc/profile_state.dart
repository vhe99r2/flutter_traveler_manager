part of 'profile_bloc.dart';

@immutable
sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}
final class ProfileLoadingState extends ProfileState {
  @override
  List<Object> get props => [];
}
class ChangePasswordProgress extends ProfileState {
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

class UpdateProfileSummarySuccessState extends ProfileState {
  final ProfileSummaryResponse summaryData;
  UpdateProfileSummarySuccessState(this.summaryData);
}

class GetSitePreferenceSuccess extends ProfileState {
  final List<SitePreferenceData> response;
  GetSitePreferenceSuccess(this.response);
  @override
  List<Object> get props => [response];
}

class ChangePasswordSuccessState extends ProfileState {

}
class SignoutSuccessState extends ProfileState {

}

class ProfileUpdateSuccessState extends ProfileState {
  final SignupResponse response;
  ProfileUpdateSuccessState(this.response);
}

class DeleteProfileSummarySuccessState extends ProfileState {

}

class GetProfileSummarySuccessState extends ProfileState {
  final ProfileSummaryResponse summaryData;
  GetProfileSummarySuccessState(this.summaryData);
}

final class ProfileThemeChangeState extends ProfileState {
  final ThemeMode themeMode;
  ProfileThemeChangeState(this.themeMode);
  @override
  List<Object> get props => [themeMode];
}
// In profile_state.dart
class GetLanguagesSuccess extends ProfileState {
  final List<LanguageDataItems> languages;
  GetLanguagesSuccess(this.languages);
  @override
  List<Object> get props => [languages];
}

class ProfileImagesUpdatedState extends ProfileState {
  final String? profileImage;
  final String? bannerImage;

  ProfileImagesUpdatedState({this.profileImage, this.bannerImage});

  @override
  List<Object?> get props => [profileImage, bannerImage];
}