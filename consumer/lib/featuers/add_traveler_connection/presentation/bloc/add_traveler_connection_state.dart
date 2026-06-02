part of 'add_traveler_connection_bloc.dart';

@immutable
sealed class AddTravelerConnectionState {}

final class AddTravelerConnectionInitial extends AddTravelerConnectionState {

}

class AddConnectionSuccess extends AddTravelerConnectionState {
  //
  final AddTravelerConnectionResponse addPhotoResponse;
  AddConnectionSuccess(this.addPhotoResponse);
}

class AddConnectionFailure extends AddTravelerConnectionState {
  final Failure failure;

  AddConnectionFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class AddConnectionLoading extends AddTravelerConnectionState {}