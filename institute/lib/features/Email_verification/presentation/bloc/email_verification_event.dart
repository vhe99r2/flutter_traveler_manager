part of 'email_verification_bloc.dart';

@immutable
sealed class EmailVerificationEvent {}

class EmailVerifyEvent extends EmailVerificationEvent {
  final String email;
  EmailVerifyEvent(this.email);
}

class ResendEmailEvent extends EmailVerificationEvent {
  final String email;
  ResendEmailEvent(this.email);
}