part of 'forget_password_bloc.dart';

@immutable
abstract class ForgetPasswordState extends Equatable {}

final class ForgetPasswordInitial extends ForgetPasswordState {
  @override
  List<Object> get props => [];
}

class  ForgetPasswordLoading extends ForgetPasswordState {
  @override
  List<Object> get props => [];
}


class ApiCallFailState extends ForgetPasswordState {
  final Failure failure;
  ApiCallFailState(this.failure);
  @override
  List<Object> get props => [failure];
}


class ApiCallSuccessState extends ForgetPasswordState {
 final ForgotPasswordResponse response;
  ApiCallSuccessState(this.response);
  @override
  List<Object> get props => [response];
}