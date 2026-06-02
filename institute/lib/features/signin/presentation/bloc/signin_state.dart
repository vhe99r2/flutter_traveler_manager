part of 'signin_bloc.dart';

@immutable
sealed class SignInState {}

final class SignInInitial extends SignInState {}
class UserLoading extends SignInState {
  @override
  List<Object> get props => [];
}

class UserLogged extends SignInState {
  final AuthenticationResponseModel user;
  UserLogged(this.user);
  @override
  List<Object> get props => [user];
}

class UserLoggedLocal extends SignInState {
  final User user;
  UserLoggedLocal(this.user);
  @override
  List<Object> get props => [user];
}


class UserLoggedFail extends SignInState {
  final Failure failure;
  UserLoggedFail(this.failure);
  @override
  List<Object> get props => [failure];
}
