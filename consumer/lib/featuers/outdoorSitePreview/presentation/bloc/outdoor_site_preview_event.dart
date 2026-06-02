part of 'outdoor_site_preview_bloc.dart';

@immutable
sealed class OutdoorSitePreviewEvent {}

class SitePreviewGetDataEvent extends OutdoorSitePreviewEvent {
  final int id;
  SitePreviewGetDataEvent(this.id);
}

class SelectedPhotoEvent extends OutdoorSitePreviewEvent {
  final OrganizationTmoSitePhoto selectedData;
  SelectedPhotoEvent(this.selectedData);
}
class AddToSavePhoto extends OutdoorSitePreviewEvent {
  final int photoId;
  AddToSavePhoto(this.photoId);
}
class AddFavouriteEvent extends OutdoorSitePreviewEvent {
  final int id;
  AddFavouriteEvent(this.id);
}


class AddSiteVisitEvent extends OutdoorSitePreviewEvent {
  final int id;
  AddSiteVisitEvent(this.id);
}
class RemoveFromFavouriteEvent extends OutdoorSitePreviewEvent {
  final int id;
  RemoveFromFavouriteEvent(this.id);
}

class PreviewCheckUserLoginEvent extends OutdoorSitePreviewEvent{
  PreviewCheckUserLoginEvent();
}
class FollowOrganizationEvent extends OutdoorSitePreviewEvent {
  final String orgId;
  final bool follow;

  FollowOrganizationEvent({required this.orgId, required this.follow});
}

class SubmitRatingEvent extends OutdoorSitePreviewEvent {
  final int siteId;
  final int rating;
  final String? comments;

  SubmitRatingEvent({
    required this.siteId,
    required this.rating,
    this.comments,
  });
}

class SubmitReportContentEvent extends OutdoorSitePreviewEvent {
  final SubmitReportContentParams params;
  SubmitReportContentEvent({
    required this.params,
  });
}