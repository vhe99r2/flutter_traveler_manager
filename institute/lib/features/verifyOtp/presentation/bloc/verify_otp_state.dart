part of 'verify_otp_bloc.dart';

@immutable
sealed class VerifyOtpState {}

final class VerifyOtpInitial extends VerifyOtpState {
  @override
  List<Object> get props => [];

}
class VerifyOtpLoading extends VerifyOtpState {
  @override
  List<Object> get props => [];
}

class VerifyOtpSuccess extends VerifyOtpState {
  final VerifyOtpOrganizationResponse response;
  VerifyOtpSuccess(this.response);
  @override
  List<Object> get props => [response];
}

class VerifyOtpFail extends VerifyOtpState {
  final Failure failure;
  VerifyOtpFail(this.failure);
  @override
  List<Object> get props => [failure];
}