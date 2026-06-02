import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_location/data/models/createCollectionLocation/create_location_response.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/repositories/collection_location_repository.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/usecases/create_location_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateLocationUsecase
    implements UseCase<CreateLocationResponse, UpdateLocationParams> {
  final CollectionLocationRepository repository;
  UpdateLocationUsecase(this.repository);

  @override
  Future<Either<Failure, CreateLocationResponse>> call(
      UpdateLocationParams params) async {
    return await repository.updateLocation(params.updatedData, params.updateId);
  }
}

class UpdateLocationParams {
  final CreateCollectionLocationParams updatedData;
  final int updateId;
  UpdateLocationParams({required this.updatedData, required this.updateId});
}
