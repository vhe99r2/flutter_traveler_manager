part of 'organization_setting_bloc.dart';

@immutable
sealed class OrganizationSettingsEvent {}

class CreateNewUserEmailBodyEvent extends OrganizationSettingsEvent {
  final String params;
  CreateNewUserEmailBodyEvent(this.params);
}

class CreateNewOrganizationDescriptionEvent extends OrganizationSettingsEvent {
  final String params;
  CreateNewOrganizationDescriptionEvent(this.params);
}

class GetOrganizationDataEvent extends OrganizationSettingsEvent {}

class UploadHomeBannerLogoImage extends OrganizationSettingsEvent {
  final HomeBannerImageLogoParams params;
  UploadHomeBannerLogoImage(this.params);
}
class GetEmailBodyDataEvent extends OrganizationSettingsEvent {}
class UpdateCityCountryDataEvent extends OrganizationSettingsEvent {
  final UpdateCityCountryParams params;
  UpdateCityCountryDataEvent(this.params);
}

class GetOrganizationDescriptionDataEvent extends OrganizationSettingsEvent {}
class DeleteEmailBodyDataEvent extends OrganizationSettingsEvent {}
class DeleteOrgnaizationDescriptionDataEvent extends OrganizationSettingsEvent {}
class DeleteHomeImageEvent extends OrganizationSettingsEvent {}
class DeleteLogoImageEvent extends OrganizationSettingsEvent {}