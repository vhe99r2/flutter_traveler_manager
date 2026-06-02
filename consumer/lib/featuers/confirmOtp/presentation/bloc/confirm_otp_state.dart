part of 'confirm_otp_bloc.dart';

@immutable
sealed class ConfirmOtpState {}

final class ConfirmOtpInitial extends ConfirmOtpState {}
class ConfirmOtpLoading extends ConfirmOtpState {
  @override
  List<Object> get props => [];
}

class ConfirmOtpSuccess extends ConfirmOtpState {
  final ConfirmOtpResponse response;
  ConfirmOtpSuccess(this.response);
  @override
  List<Object> get props => [response];
}


class ResendOtpSuccess extends ConfirmOtpState {
  final ResendOtpResponse response;
  ResendOtpSuccess(this.response);
  @override
  List<Object> get props => [response];
}
class ConfirmOtpFail extends ConfirmOtpState {
  final Failure failure;
  ConfirmOtpFail(this.failure);
  @override
  List<Object> get props => [failure];
}