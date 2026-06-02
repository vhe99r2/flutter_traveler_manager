part of 'email_verification_bloc.dart';

@immutable
sealed class EmailVerificationState {}

final class EmailVerificationInitial extends EmailVerificationState {}


class  EmailVerificationLoading extends EmailVerificationState {
  @override
  List<Object> get props => [];
}


class EmailVerificationFailureState extends EmailVerificationState {
  final Failure failure;
  EmailVerificationFailureState(this.failure);
  @override
  List<Object> get props => [failure];
}


class EmailVerifySuccessState extends EmailVerificationState {
  final EmailVerifyResponseModel response;
  EmailVerifySuccessState(this.response);
  @override
  List<Object> get props => [response];
}

class ResendEmailSuccessState extends EmailVerificationState {
  final ResendEmailResponseModel response;
  ResendEmailSuccessState(this.response);
  @override
  List<Object> get props => [response];
}