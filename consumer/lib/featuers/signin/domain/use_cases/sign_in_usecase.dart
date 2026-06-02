import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/featuers/signin/data/models/user/authentication_response_model.dart';
import 'package:tmo/featuers/signin/domain/entities/user/user.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/signin_repository.dart';


class SignInUseCase implements UseCase<AuthenticationResponseModel, SignInParams> {
  final SignInRepository repository;
  SignInUseCase(this.repository);

  @override
  Future<Either<Failure, AuthenticationResponseModel>> call(SignInParams params) async {
    return await repository.signIn(params);
  }
}

class SignInParams  extends Equatable{
  final String email;
  final String password;
  const SignInParams({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    "email": email,
    "password": password,
  };

  @override
  List<Object?> get props => [email,password];
}