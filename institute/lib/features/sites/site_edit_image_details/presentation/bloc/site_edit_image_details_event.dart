import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/usecases.dart';

abstract class SiteEditImageDetailsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Add more events as needed
class EditImageDetailsSiteEditImageDetailsEvent
    extends SiteEditImageDetailsEvent {
  EditImageDetailsSiteEditImageDetailsEvent(this.param);

  final EditImageDetailsSiteEditImageDetailsParams param;
  @override
  List<Object?> get props => [param];
}

class GetCurrentLocationsEvent extends SiteEditImageDetailsEvent {
}

class GetVideoPlayPause extends SiteEditImageDetailsEvent {
}


class GetSelectedLocationEvent extends SiteEditImageDetailsEvent {
  final LatLng selectedLocation;
  GetSelectedLocationEvent(this.selectedLocation);
}


class UpdateSiteEditImageDetailsEvent extends SiteEditImageDetailsEvent {
  UpdateSiteEditImageDetailsEvent(this.params);

  final UpdateSiteEditImageDetailsParams params;

  @override
  List<Object?> get props => [params];
}

class GetSiteEditImageDetailsDetailEvent extends SiteEditImageDetailsEvent {
  GetSiteEditImageDetailsDetailEvent(this.param);

  final EditImageDetailsSiteEditImageDetailsParams param;
  @override
  List<Object?> get props => [param];
}
