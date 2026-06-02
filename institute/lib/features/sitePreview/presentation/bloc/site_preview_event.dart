part of 'site_preview_bloc.dart';

@immutable
sealed class SitePreviewEvent {}
class SitePreviewGetDataEvent extends SitePreviewEvent {
  final int id;
  SitePreviewGetDataEvent(this.id);
}

class SelectedPhotoEvent extends SitePreviewEvent {
  final OrganizationTmoSitePhoto selectedData;
  SelectedPhotoEvent(this.selectedData);
}


class SelectedPhotoQRCodeEvent extends SitePreviewEvent {
 final  QRCodeGenerationParams params;
 SelectedPhotoQRCodeEvent(this.params);
}

class PreviewCheckUserLoginEvent extends SitePreviewEvent{
  PreviewCheckUserLoginEvent();
}