part of 'outdoor_site_preview_bloc.dart';

@immutable
sealed class OutdoorSitePreviewState {}

final class OutdoorSitePreviewInitial extends OutdoorSitePreviewState {}

final class SitePreviewLoading extends OutdoorSitePreviewState {}

final class SitePreviewApiSuccess extends OutdoorSitePreviewState {
  final SiteDetailData response;
  SitePreviewApiSuccess(this.response);
}
final class AddToSavePhotoApiSuccess extends OutdoorSitePreviewState {
  final AddFavouriteResponse response;
  AddToSavePhotoApiSuccess(this.response);
}
final class AddToFavouriteApiSuccess extends OutdoorSitePreviewState {
  final AddFavouriteResponse response;
  AddToFavouriteApiSuccess(this.response);
}

final class AddSiteVisitApiSuccess extends OutdoorSitePreviewState {
  final AddFavouriteResponse response;
  AddSiteVisitApiSuccess(this.response);
}

final class RemoveFromFavouriteApiSuccess extends OutdoorSitePreviewState {
  final AddFavouriteResponse response;
  RemoveFromFavouriteApiSuccess(this.response);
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
class FollowOrganizationSuccess extends OutdoorSitePreviewState {
  final FollowOrganizationResponse response;

  FollowOrganizationSuccess(this.response);
}

class RatingSubmittedSuccess extends OutdoorSitePreviewState {
  final RatingResponse response;
  RatingSubmittedSuccess(this.response);
}
final class RatingSubmittingState extends OutdoorSitePreviewState {}
final class ReportContentSubmittingSuccessState extends OutdoorSitePreviewState {
  final ReportContentResponse response;
  ReportContentSubmittingSuccessState(this.response);
}