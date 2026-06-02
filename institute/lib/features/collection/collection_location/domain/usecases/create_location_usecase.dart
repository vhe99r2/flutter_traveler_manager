import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/repositories/collection_category_repository.dart';
import 'package:tmo_institution/features/collection/collection_location/data/models/Collection_location_response.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/repositories/collection_location_repository.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/createSubcollection/Create_subcollection_response.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/repositories/sub_collection_list_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/createCollectionLocation/create_location_response.dart';

class CreateCollectionLocationUsecase
    implements UseCase<CreateLocationResponse, CreateCollectionLocationParams> {
  final CollectionLocationRepository repository;

  CreateCollectionLocationUsecase(this.repository);

  @override
  Future<Either<Failure, CreateLocationResponse>> call(
      CreateCollectionLocationParams params) async {
    return await repository.createCollectionLocation(params);
  }
}

class CreateCollectionLocationParams extends Equatable {
  final String locationName;
  final String street;
  final String city;
  final String province;
  final String postalCode;
  final String country;
  final bool mainLocation;
  final String state;

  const CreateCollectionLocationParams(
      {required this.locationName,
      required this.street,
      required this.city,
      required this.province,
      required this.postalCode,
      required this.country,
      required this.mainLocation,
      required this.state});

  Map<String, dynamic> toJson() => {
        "location_name": locationName,
        "street": street,
        "city": city,
        "province": province,
        "postal_code": postalCode,
        "country": country,
        "main_location": mainLocation,
        "state": state
      };

  @override
  List<Object?> get props => [
        locationName,
        street,
        city,
        province,
        postalCode,
        country,
        mainLocation,
        state
      ];
}
