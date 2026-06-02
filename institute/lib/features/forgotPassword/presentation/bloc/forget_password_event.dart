part of 'forget_password_bloc.dart';
@immutable
abstract class ForgetPasswordEvent {}
class SubmitEmail extends ForgetPasswordEvent {
  final String email;
  SubmitEmail(this.email);
}