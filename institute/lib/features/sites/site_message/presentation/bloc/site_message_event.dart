import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';

abstract class SiteMessageEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Add more events as needed
class CreateSiteEvent extends SiteMessageEvent {
  CreateSiteEvent(this.param);

  final CreateSiteParams param;
  @override
  List<Object?> get props => [param];
}

class UpdateSiteMessageEvent extends SiteMessageEvent {
  UpdateSiteMessageEvent(this.param);

  final CreateSiteParams param;

  @override
  List<Object?> get props => [param];
}

class GetCurrentLocationItemEvent extends SiteMessageEvent {}

class GetSiteMessageDetailEvent extends SiteMessageEvent {
  GetSiteMessageDetailEvent(this.id);

  final int id;
  @override
  List<Object?> get props => [id];
}
