part of 'add_traveler_connection_bloc.dart';

@immutable
sealed class AddTravelerConnectionEvent {}
class AddConnectionEvent extends AddTravelerConnectionEvent {
  final String emailOrUserName;
  AddConnectionEvent(this.emailOrUserName);
}