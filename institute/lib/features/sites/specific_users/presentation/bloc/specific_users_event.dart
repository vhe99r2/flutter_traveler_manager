part of 'specific_users_bloc.dart';

@immutable
sealed class SpecificUsersEvent {}

class GetSpecificUserEvent extends SpecificUsersEvent {

}

class SelectUserEvent extends SpecificUsersEvent {
  final  SpecificUserData data;
  SelectUserEvent(this.data);
}

