import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {

  @override
  List<Object> get props => [];
}

// General failures
class ServerFailure extends Failure {
  final String message;
  ServerFailure(this.message);
  @override
  List<Object> get props => [message];
}

class CacheFailure extends Failure {

}

class NetworkFailure extends Failure {
  final String message;


  NetworkFailure(this.message);
  @override
  List<Object> get props => [message];
}

class ExceptionFailure extends Failure {
  final String message;

  ExceptionFailure(this.message);
  @override
  List<Object> get props => [message];
}

class CredentialFailure extends Failure {
  final String message;

  CredentialFailure(this.message);
  @override
  List<Object> get props => [message];
}

class AuthenticationFailure extends Failure {
  final String message;

  AuthenticationFailure(this.message);
  @override
  List<Object> get props => [message];
}
