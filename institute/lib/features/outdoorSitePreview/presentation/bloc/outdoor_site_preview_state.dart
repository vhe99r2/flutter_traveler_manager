part of 'outdoor_site_preview_bloc.dart';

@immutable
sealed class OutdoorSitePreviewState {}

final class OutdoorSitePreviewInitial extends OutdoorSitePreviewState {}


final class SitePreviewLoading extends OutdoorSitePreviewState {

}

final class SitePreviewApiSuccess extends OutdoorSitePreviewState {
  final SiteDetailData response;
  SitePreviewApiSuccess(this.response);
}

final class SelectedPhotoIndex extends OutdoorSitePreviewState {
  final OrganizationTmoSitePhoto selectedData;
  SelectedPhotoIndex(this.selectedData);
}

final class UserTokenSuccessState extends OutdoorSitePreviewState {
  final String token;
  UserTokenSuccessState(this.token);
}


class SitePreviewFail extends OutdoorSitePreviewState {
  final Failure failure;
  SitePreviewFail(this.failure);
  @override
  List<Object> get props => [failure];
}