import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/user/signup_response.dart';
import '../repositories/signup_repository.dart';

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
  final String email;
  final String password;
  final String contactNumber;
  final int contactCountryCode;
  final String companyName;
  final String companyWebsite;
  final int companySize;
  final int primaryUseOfApp;
  final int organizationTpyes;
  final int roleOfAdmin;
  final int organizationCollectionSize;

  const SignUpParams(
      {required this.companyName,
      required this.companyWebsite,
        required this.organizationTpyes,
      required this.companySize,
        required this.roleOfAdmin,
      required this.primaryUseOfApp,
      required this.organizationCollectionSize,
      required this.firstName,
      required this.lastName,
      required this.email,
      required this.password,
      required this.contactNumber,
      required this.contactCountryCode});

  Map<String, dynamic> toJson() => {
        "company_name": companyName,
        "company_website": companyWebsite,
        "industry":"Technology",
        "company_size": companySize,
         "organization_type_id": organizationTpyes,
        "role_of_admin":roleOfAdmin,
        "primary_use_of_app": primaryUseOfApp,
        "organization_collection_size": organizationCollectionSize,
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "password": password,
        "contact_number": contactNumber,
        "contact_country_code": contactCountryCode,
      };

  @override
  // TODO: implement props
  List<Object?> get props => [
        companyName,
        companyWebsite,
        organizationTpyes,
        companySize,
        primaryUseOfApp,
        roleOfAdmin,
        organizationCollectionSize,
        firstName,
        lastName,
        email,
        password,
        contactNumber,
        contactCountryCode
      ];
}
