part of 'confirm_otp_bloc.dart';

@immutable
sealed class ConfirmOtpEvent {}
class ConfirmOtp extends ConfirmOtpEvent {
  final ConfirmOtpParams params;
  ConfirmOtp(this.params);
}

class ResendOtpEvent extends ConfirmOtpEvent {
  final String email;
  ResendOtpEvent(this.email);
}
