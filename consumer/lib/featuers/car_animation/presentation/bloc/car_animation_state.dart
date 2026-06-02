part of 'car_animation_bloc.dart';
@immutable
sealed class CarAnimationState {}

class CarTracking extends CarAnimationState {

  final LatLng? currentPosition;
  final LatLng? previousPosition;

   CarTracking({this.currentPosition, this.previousPosition});

  CarTracking copyWith({
    LatLng? currentPosition,
    LatLng? previousPosition,
  }) {
    return CarTracking(
      currentPosition: currentPosition ?? this.currentPosition,
      previousPosition: previousPosition ?? this.previousPosition,
    );
  }

  @override
  List<Object?> get props => [currentPosition, previousPosition];
}
