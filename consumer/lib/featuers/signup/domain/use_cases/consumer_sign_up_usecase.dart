import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/featuers/signup/domain/repositories/signup_repository.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/user/signup_response.dart';

class ConsumerSignUpUsecase implements UseCase<SignupResponse, SignUpParams> {
  final SignupRepository repository;

  ConsumerSignUpUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(SignUpParams params) async {
    return await repository.signup(params);
  }
}

class SignUpParams extends Equatable {
  final String firstName;
  final String lastName;
  final String userName;
  final String email;
  final String password;
  final String contactNumber;
  final int contactCountryCode;
  final String countryName;
  final int language;
  final int primaryUseofApp;

  const SignUpParams(
      {required this.firstName,
      required this.lastName,
      required this.userName,
      required this.email,
      required this.password,
      required this.contactNumber,
      required this.contactCountryCode,
      required this.countryName,
      required this.language,
      required this.primaryUseofApp});

  Map<String, dynamic> toJson() => {
        "first_name": firstName,
        "last_name": lastName,
        "username": userName,
        "email": email,
        "password": password,
        "contact_number": contactNumber,
        "contact_country_code": contactCountryCode,
        "country_name":countryName,
        "language": language,
        "primaryUseofApp": primaryUseofApp
      };

  @override
  // TODO: implement props
  List<Object?> get props => [
        firstName,
        lastName,
        userName,
        email,
        password,
        contactNumber,
        contactCountryCode,
      ];
}
