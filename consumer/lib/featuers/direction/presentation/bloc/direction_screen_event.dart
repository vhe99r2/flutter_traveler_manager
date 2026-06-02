part of 'direction_screen_bloc.dart';

@immutable
sealed class DirectionScreenEvent {}

class GetShortestPathEvent extends DirectionScreenEvent {
  final List<LatLng> params;
  GetShortestPathEvent(this.params);
}
class GetDirectionEvent extends DirectionScreenEvent {
  final GetStepParams params;
  GetDirectionEvent(this.params);
}

class UpdateCurrentMarkerEvent extends DirectionScreenEvent {
  final Marker marker;
  UpdateCurrentMarkerEvent(this.marker);
}

class AddMarkerEvent extends DirectionScreenEvent {
  final Marker marker;
  AddMarkerEvent(this.marker);
}

class SitePreviewGetDataEvent extends DirectionScreenEvent {
  final int id;
  SitePreviewGetDataEvent(this.id);
}

class OnIndexChange extends DirectionScreenEvent {
  final int index;
  OnIndexChange(this.index);
}

class FetchCurrentLocationEvent extends DirectionScreenEvent {

}

class StartChangeLocationUpdate extends DirectionScreenEvent {
}