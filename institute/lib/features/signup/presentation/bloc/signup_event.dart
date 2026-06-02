part of 'signup_bloc.dart';

@immutable
sealed class SignupEvent {}

class SignUpUser extends SignupEvent {
  final SignUpParams params;
  SignUpUser(this.params);
}

class CheckUser extends SignupEvent {}
class GetPrimaryUseOfApp extends SignupEvent {}
class GetOrganizationSize extends SignupEvent {}
class GetOrganizationCollectionSize extends SignupEvent {}
class GetYourRole extends SignupEvent {}
class GetOrganizationTypes extends SignupEvent {}

