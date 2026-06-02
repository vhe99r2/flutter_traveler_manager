part of 'signup_bloc.dart';

@immutable
sealed class SignupEvent {}

class SignUpUser extends SignupEvent {
  final SignUpParams params;
  SignUpUser(this.params);
}
class GetSitePreferenceEvent extends SignupEvent {

}
class CheckUser extends SignupEvent {}
class GetLanguagesEvent extends SignupEvent {}

