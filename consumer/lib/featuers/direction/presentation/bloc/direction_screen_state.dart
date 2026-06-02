part of 'direction_screen_bloc.dart';

@immutable
sealed class DirectionScreenState {}

final class DirectionScreenInitial extends DirectionScreenState {}

class DirectionLoading extends DirectionScreenState {
}

class DirectionLoaded extends DirectionScreenState {
  final RouteDirectionResponse data;
  DirectionLoaded(this.data);
}

class DirectionError extends DirectionScreenState {
  final Failure failure;
  DirectionError(this.failure);
}

class UpdateCurrentMarker extends DirectionScreenState {
  final Marker marker;
  UpdateCurrentMarker(this.marker);
}

class Addmarker extends DirectionScreenState {
  final Marker marker;
  Addmarker(this.marker);
}

class SiteDetailsLoading extends DirectionScreenState {
}

class SiteDetailsLoaded extends DirectionScreenState {
  SiteDetailData response;
  SiteDetailsLoaded(this.response);
}

class SiteDetailsError extends DirectionScreenState {
  final Failure failure;
  SiteDetailsError(this.failure);
}

class ShortesRouteLoading extends DirectionScreenState {
}

class ShortesRouteLoaded extends DirectionScreenState {
  final String data;
  ShortesRouteLoaded(this.data);
}

class ShortesRouteError extends DirectionScreenState {
  final Failure failure;
  ShortesRouteError(this.failure);
}

class StartUpdateChangeLocationState extends DirectionScreenState {
  final Position changePosition;
  StartUpdateChangeLocationState(this.changePosition);
  @override
  List<Object> get props => [changePosition];
}
class OnIndexChangeState extends DirectionScreenState {
  final int index;
  OnIndexChangeState(this.index);
}

class LoadingState extends DirectionScreenState {
}

class FetchCurrentLocationState extends DirectionScreenState {
  final Position currentPosition;
  FetchCurrentLocationState(this.currentPosition);
}

class DataFetchFail extends DirectionScreenState {
  final Failure failure;
  DataFetchFail(this.failure);
}