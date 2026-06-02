part of 'site_preview_bloc.dart';

@immutable
sealed class SitePreviewState {}

final class SitePreviewInitial extends SitePreviewState {

}

final class SitePreviewLoading extends SitePreviewState {

}

final class SitePreviewApiSuccess extends SitePreviewState {
  final SiteDetailData response;
  SitePreviewApiSuccess(this.response);
}

final class AddToFavouriteApiSuccess extends SitePreviewState {
  final AddFavouriteResponse response;
  AddToFavouriteApiSuccess(this.response);
}

final class AddSiteVisitApiSuccess extends SitePreviewState {
  final AddFavouriteResponse response;
  AddSiteVisitApiSuccess(this.response);
}

final class RemoveFromFavouriteApiSuccess extends SitePreviewState {
  final AddFavouriteResponse response;
  RemoveFromFavouriteApiSuccess(this.response);
}

final class AddToSavePhotoApiSuccess extends SitePreviewState {
  final AddFavouriteResponse response;
  AddToSavePhotoApiSuccess(this.response);
}
class ShowThanksPopState extends SitePreviewState {
  ShowThanksPopState();
}

final class SelectedPhotoIndex extends SitePreviewState {
  final OrganizationTmoSitePhoto selectedData;
  SelectedPhotoIndex(this.selectedData);
}

final class UserTokenSuccessState extends SitePreviewState {
  final String token;
  UserTokenSuccessState(this.token);
}


class SitePreviewFail extends SitePreviewState {
  final Failure failure;
  SitePreviewFail(this.failure);
  @override
  List<Object> get props => [failure];
}
class FollowOrganizationSuccess extends SitePreviewState {
  final FollowOrganizationResponse response;

  FollowOrganizationSuccess(this.response);
}

class RatingSubmittedSuccess extends SitePreviewState {
  final RatingResponse response;
  RatingSubmittedSuccess(this.response);
}
final class RatingSubmittingState extends SitePreviewState {}
final class ReportContentSubmittingSuccessState extends SitePreviewState {
  final ReportContentResponse response;
  ReportContentSubmittingSuccessState(this.response);
}
