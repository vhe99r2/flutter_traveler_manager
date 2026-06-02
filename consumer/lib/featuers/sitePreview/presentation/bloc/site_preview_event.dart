part of 'site_preview_bloc.dart';

@immutable
sealed class SitePreviewEvent {}
class SitePreviewGetDataEvent extends SitePreviewEvent {
  final int id;
  final int ticketId;
  SitePreviewGetDataEvent(this.id, this.ticketId);
}

class SelectedPhotoEvent extends SitePreviewEvent {
  final OrganizationTmoSitePhoto selectedData;
  SelectedPhotoEvent(this.selectedData);
}

class AddFavouriteEvent extends SitePreviewEvent {
  final int id;
  AddFavouriteEvent(this.id);
}

class AddSiteVisitEvent extends SitePreviewEvent {
  final int id;
  AddSiteVisitEvent(this.id);
}

class AddToSavePhoto extends SitePreviewEvent {
  final int photoId;
  AddToSavePhoto(this.photoId);
}

class ShowThanksPopEvent extends SitePreviewEvent {
  ShowThanksPopEvent();
}

class RemoveFromFavouriteEvent extends SitePreviewEvent {
  final int id;
  RemoveFromFavouriteEvent(this.id);
}

class PreviewCheckUserLoginEvent extends SitePreviewEvent{
  PreviewCheckUserLoginEvent();
}
class FollowOrganizationEvent extends SitePreviewEvent {
  final String orgId;
  final bool follow;

  FollowOrganizationEvent({required this.orgId, required this.follow});
}

class SubmitRatingEvent extends SitePreviewEvent {
  final int siteId;
  final int rating;
  final String? comments;

  SubmitRatingEvent({
    required this.siteId,
    required this.rating,
    this.comments,
  });
}

class SubmitReportContentEvent extends SitePreviewEvent {
  final SubmitReportContentParams params;
  SubmitReportContentEvent({
    required this.params,
  });
}