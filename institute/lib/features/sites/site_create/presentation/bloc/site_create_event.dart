import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/get_site_name_avaiablity_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/usecases.dart';

abstract class SiteCreateEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Add more events as needed
class CreateSiteCreateEvent extends SiteCreateEvent {
  CreateSiteCreateEvent(this.param);

  final CreateSiteCreateParams param;
  @override
  List<Object?> get props => [param];
}

class GetCurrentLocationEvent extends SiteCreateEvent {}
class GetRegionLevelEvent extends SiteCreateEvent {}
class GetLanguageEvent extends SiteCreateEvent {}

class GetSelectedLocationEvent extends SiteCreateEvent {
  final LatLng selectedLocation;
  GetSelectedLocationEvent(this.selectedLocation);
}

class UpdateSiteCreateEvent extends SiteCreateEvent {
  UpdateSiteCreateEvent(this.params);

  final UpdateSiteCreateParams params;

  @override
  List<Object?> get props => [params];
}

class CheckSiteNameAvailableEvent extends SiteCreateEvent {
  CheckSiteNameAvailableEvent(this.params);

  final CheckSiteNameParams params;

  @override
  List<Object?> get props => [params];
}

class GetSiteCreateDetailEvent extends SiteCreateEvent {
  GetSiteCreateDetailEvent(this.detailId);

  final int detailId;
  @override
  List<Object?> get props => [detailId];
}
