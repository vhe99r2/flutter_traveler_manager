import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/repositories/source_contact_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/createContactEntity/Create_source_contact_response.dart';
import '../../../../../../../core/error/failures.dart';
import '../../../../../../../core/usecases/usecase.dart';

class CreateSourceContactUsecase
    implements UseCase<CreateSourceContactResponse, CreateSourceContactParams> {
  final SourceContactRepository repository;
  CreateSourceContactUsecase(this.repository);

  @override
  Future<Either<Failure, CreateSourceContactResponse>> call(
      CreateSourceContactParams params) async {
    return await repository.createSourceContact(params);
  }
}

class CreateSourceContactParams extends Equatable {
  final String firstName;
  final String lastName;
  final String type;
  final String address1;
  final String address2;
  final String address3;
  final String town;
  final String city;
  final String county;
  final String province;
  final String state;
  final String postcode;
  final String country;
  final String contact;

  const CreateSourceContactParams({
    required this.firstName,
    required this.lastName,
    required this.type,
    required this.address1,
    required this.address2,
    required this.address3,
    required this.town,
    required this.city,
    required this.county,
    required this.province,
    required this.state,
    required this.postcode,
    required this.country,
    required this.contact,
  });

  Map<String, dynamic> toJson() => {
        "first_name": firstName,
        "last_name": lastName,
        "type": type,
        "address1": address1,
        "address2": address2,
        "address3": address3,
        "town": town,
        "city": city,
        "county": "Orange County",
        "province": province,
        "state": state,
        "postcode": postcode,
        "country": country,
        "contact": contact,
        "source_type": "CONTACT"
      };

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        type,
        address1,
        address2,
        address3,
        town,
        city,
        county,
        province,
        state,
        postcode,
        country,
        contact,
      ];
}
