part of 'site_preview_bloc.dart';

@immutable
sealed class SitePreviewState {}

final class SitePreviewInitial extends SitePreviewState {

}

final class SitePreviewLoading extends SitePreviewState {

}

class QRLoaded extends SitePreviewState {
  final List<int> qrBytes;
  QRLoaded(this.qrBytes);
}

final class SitePreviewApiSuccess extends SitePreviewState {
  final SiteDetailData response;
  SitePreviewApiSuccess(this.response);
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
