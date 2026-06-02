import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_generate_image_video_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/usecases.dart';

abstract class SiteSelectMediaEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Add more events as needed
class CreateSiteSelectMediaEvent extends SiteSelectMediaEvent {
  CreateSiteSelectMediaEvent(this.param);

  final CreateSiteSelectMediaParams param;
  @override
  List<Object?> get props => [param];
}

class GenerateImageVideoMediaEvent extends SiteSelectMediaEvent {
  GenerateImageVideoMediaEvent(this.params);

  final GenerateImageVideoSelectMediaParams params;

  @override
  List<Object?> get props => [params];
}

class GetSiteSelectMediaDetailEvent extends SiteSelectMediaEvent {
  GetSiteSelectMediaDetailEvent(this.param);

  final CreateSiteSelectMediaParams param;
  @override
  List<Object?> get props => [param];
}

class GetImagesSiteEvent extends SiteSelectMediaEvent {
  GetImagesSiteEvent();
  @override
  List<Object?> get props => [];
}
class GetVideosSiteEvent extends SiteSelectMediaEvent {
  GetVideosSiteEvent();
  @override
  List<Object?> get props => [];
}
class GetObjectsSiteEvent extends SiteSelectMediaEvent {
  GetObjectsSiteEvent();

  @override
  List<Object?> get props => [];
}

class DeleteTmoSiteSavedPhotoEvent extends SiteSelectMediaEvent {
  final int index;
  final int photoId;
  DeleteTmoSiteSavedPhotoEvent(this.index,this.photoId);
  @override
  List<Object?> get props => [index, photoId];
}
