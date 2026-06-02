part of 'reset_password_bloc.dart';

@immutable
sealed class ResetPasswordState {}

final class ResetPasswordInitial extends ResetPasswordState {}
final class ResetPasswordLoadingState extends ResetPasswordState {}
final class ResetPasswordSuccessState extends ResetPasswordState {
  final ResetPasswordResponse response;
  ResetPasswordSuccessState(this.response);
  @override
  List<Object> get props => [response];
}
class ResetPasswordFail extends ResetPasswordState {
  final Failure failure;
  ResetPasswordFail(this.failure);
  @override
  List<Object> get props => [failure];
}
