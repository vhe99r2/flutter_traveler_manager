part of 'signup_bloc.dart';

@immutable
sealed class SignupState {}

final class SignupInitial extends SignupState {
  @override
  List<Object> get props => [];
}

class SignupLoading extends SignupState {
  @override
  List<Object> get props => [];
}

class UserCreate extends SignupState {
  final SignupResponse user;
  UserCreate(this.user);
  @override
  List<Object> get props => [user];
}

class GetSitePreferenceSuccess extends SignupState {
  final List<SitePreferenceData> response;
  GetSitePreferenceSuccess(this.response);
  @override
  List<Object> get props => [response];
}


class SignupCreateFail extends SignupState {
  final Failure failure;
  SignupCreateFail(this.failure);
  @override
  List<Object> get props => [failure];
}
class GetLanguagesSuccess extends SignupState {
  final List<LanguageDataItems> languages;
  GetLanguagesSuccess(this.languages);
  @override
  List<Object> get props => [languages];
}

