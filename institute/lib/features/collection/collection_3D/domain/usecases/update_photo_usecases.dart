import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_3D/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';

class AddPhotoCollectionThreeDimensionUsecase
    implements UseCase<AddPhotoResponse, AddPhotoCollectionParams> {
  final CollectionThreeDimensionRepository repository;
  AddPhotoCollectionThreeDimensionUsecase(this.repository);

  @override
  Future<Either<Failure, AddPhotoResponse>> call(
      AddPhotoCollectionParams params) {
    return repository.onUpdatePhoto(params, params.colleactionId);
  }
}
