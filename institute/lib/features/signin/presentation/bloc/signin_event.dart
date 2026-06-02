part of 'signin_bloc.dart';

@immutable
sealed class SignInEvent {}

class SignInUser extends SignInEvent {
  final SignInParams params;
  SignInUser(this.params);
}

class CheckUser extends SignInEvent {}
