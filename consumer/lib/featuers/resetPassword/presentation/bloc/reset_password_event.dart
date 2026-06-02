part of 'reset_password_bloc.dart';

@immutable
abstract class ResetPasswordEvent {}
 class ResetPasswordSubmitEvent extends ResetPasswordEvent {
  final ResetPasswordParams params;
  ResetPasswordSubmitEvent(this.params);
}