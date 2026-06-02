part of 'verify_otp_bloc.dart';

@immutable
sealed class VerifyOtpEvent {}
class VerifyOtp extends VerifyOtpEvent {
  final VerifyOtpParams params;
  VerifyOtp(this.params);
}

class ResendOtpEvent extends VerifyOtpEvent {
  final ResendVerifyOtpParams params;
  ResendOtpEvent(this.params);
}