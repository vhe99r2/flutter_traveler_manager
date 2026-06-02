import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/usecases.dart';

abstract class SiteMediaItemsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Add more events as needed
class CreateSiteMediaItemsEvent extends SiteMediaItemsEvent {
  CreateSiteMediaItemsEvent(this.param);

  final CreateSiteMediaItemsParams param;
  @override
  List<Object?> get props => [param];
}

class UpdateSiteMediaItemsEvent extends SiteMediaItemsEvent {
  UpdateSiteMediaItemsEvent(this.params);

  final UpdateSiteMediaItemsParams params;

  @override
  List<Object?> get props => [params];
}

class GetSiteMediaItemsDetailEvent extends SiteMediaItemsEvent {
  GetSiteMediaItemsDetailEvent(this.param);

  final CreateSiteMediaItemsParams param;
  @override
  List<Object?> get props => [param];
}

class DeleteTmoSitePhotoByIdEvent extends SiteMediaItemsEvent {
  final int selectedIndex;
  DeleteTmoSitePhotoByIdEvent(this.selectedIndex);
  @override
  List<Object?> get props => [selectedIndex];
}
