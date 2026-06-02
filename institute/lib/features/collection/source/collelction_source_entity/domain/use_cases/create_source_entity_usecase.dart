import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/createSourceEntity/Create_source_entity_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/repositories/source_entity_repository.dart';
import '../../../../../../../core/error/failures.dart';
import '../../../../../../../core/usecases/usecase.dart';

class CreateSourceEntityUsecase
    implements UseCase<CreateSourceEntityResponse, CreateSourceEntityParams> {
  final SourceEntityRepository repository;
  CreateSourceEntityUsecase(this.repository);

  @override
  Future<Either<Failure, CreateSourceEntityResponse>> call(
      CreateSourceEntityParams params) async {
    return await repository.createSourceEntity(params);
  }
}

class CreateSourceEntityParams extends Equatable {
  final String name;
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

  const CreateSourceEntityParams({
    required this.name,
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
        "first_name": name,
        "last_name": "",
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
        "source_type": "ENTITY"
      };

  @override
  List<Object?> get props => [
        name,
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
