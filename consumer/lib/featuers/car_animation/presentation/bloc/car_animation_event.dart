part of 'car_animation_bloc.dart';

@immutable
sealed class CarAnimationEvent {}
class StartTracking extends CarAnimationEvent {}
class StopTracking extends CarAnimationEvent {}
class LocationUpdated extends CarAnimationEvent {
  final LatLng newPosition;
  LocationUpdated(this.newPosition);
}