import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_location/data/models/createCollectionLocation/create_location_response.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/repositories/collection_location_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteLocationUsecase
    implements UseCase<CreateLocationResponse, DeleteLocationParams> {
  final CollectionLocationRepository repository;
  DeleteLocationUsecase(this.repository);

  @override
  Future<Either<Failure, CreateLocationResponse>> call(
      DeleteLocationParams params) async {
    return await repository.deleteLocation(params.deleteId);
  }
}

class DeleteLocationParams {
  final int deleteId;
  DeleteLocationParams({required this.deleteId});
}
