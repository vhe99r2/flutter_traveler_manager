import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../../signup/data/models/user/signup_response.dart';
import '../../data/models/CreateUserEmailBodyResponse.dart';
import '../repositories/organization_setting_repository.dart';

class UpdateCityCountryUsecase
    implements UseCase<SignupResponse, UpdateCityCountryParams> {
  final OrganizationSettingRepository repository;
  UpdateCityCountryUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      UpdateCityCountryParams params) async {
    return await repository.updateCityCountry(params);
  }
}

class UpdateCityCountryParams extends Equatable {

  final String city;
  final String country;


  const UpdateCityCountryParams(
      {
        required this.city,
        required this.country});

  Map<String, dynamic> toJson() => {

    "city": city,
    "country": country,
  };

  @override
  List<Object?> get props => [
    city,
    country,
  ];
}


