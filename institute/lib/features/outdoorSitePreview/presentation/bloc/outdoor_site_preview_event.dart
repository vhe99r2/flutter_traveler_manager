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

class PreviewCheckUserLoginEvent extends OutdoorSitePreviewEvent{
  PreviewCheckUserLoginEvent();
}