part of 'organization_setting_bloc.dart';

@immutable
sealed class OrganizationSettingsState {}

final class OrganizationSettingInitial extends OrganizationSettingsState {}

final class OrganizationSettingLoading extends OrganizationSettingsState {

}
final class CreateNewUserEmailBodySuccess extends OrganizationSettingsState {
  final CreateUserEmailBodyResponse createdData;
  CreateNewUserEmailBodySuccess(this.createdData);
}



final class CreateOrganizationDescriptionSuccess extends OrganizationSettingsState {
  final CreateOrganizationDescriptionResponse createdData;
  CreateOrganizationDescriptionSuccess(this.createdData);
}
final class UploadHomeBannerImageSuccess extends OrganizationSettingsState {
  final UploadHomeImageLogoResponse createdData;
  UploadHomeBannerImageSuccess(this.createdData);
}

class GetProfileDataState extends OrganizationSettingsState {
  final ProfileData details;
  GetProfileDataState(this.details);
}


class DeleteEmailBodyDataState extends OrganizationSettingsState {
  final SignupResponse deleteEmailBodyData;
  DeleteEmailBodyDataState(this.deleteEmailBodyData);
}

class DeleteOrganizationDescriptionDataState extends OrganizationSettingsState {
  final SignupResponse deleteEmailBodyData;
  DeleteOrganizationDescriptionDataState(this.deleteEmailBodyData);
}

class DeleteHomeImageDataState extends OrganizationSettingsState {
  final SignupResponse deleteHomeImage;
  DeleteHomeImageDataState(this.deleteHomeImage);
}

class UpdateCityCountryDataSuccessState extends OrganizationSettingsState {
  final SignupResponse response;
  UpdateCityCountryDataSuccessState(this.response);
}

class DeleteLogoImageDataState extends OrganizationSettingsState {
  final SignupResponse deleteHomeImage;
  DeleteLogoImageDataState(this.deleteHomeImage);
}

final class OrganizationSettingFail extends OrganizationSettingsState {
  final Failure failure;
  OrganizationSettingFail(this.failure);
  @override
  List<Object> get props => [failure];
}
final class GetEmailBodyDataState extends OrganizationSettingsState {
  final CreateUserEmailBodyData? emailBodyData;

  GetEmailBodyDataState(this.emailBodyData);

  @override
  List<Object?> get props => [emailBodyData];
}

final class GetOrganizationDescriptionDataState extends OrganizationSettingsState {
  final CreateOrgDescriptionData? emailBodyData;

  GetOrganizationDescriptionDataState(this.emailBodyData);

  @override
  List<Object?> get props => [emailBodyData];
}