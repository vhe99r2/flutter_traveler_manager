import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';

class AddPhotoCollectionMediaDetailUsecase
    implements UseCase<AddPhotoResponse, AddPhotoCollectionParams> {
  final CollectionMediaDetailRepository repository;
  AddPhotoCollectionMediaDetailUsecase(this.repository);

  @override
  Future<Either<Failure, AddPhotoResponse>> call(
      AddPhotoCollectionParams params) {
    return repository.onUpdatePhoto(params, params.colleactionId);
  }
}
