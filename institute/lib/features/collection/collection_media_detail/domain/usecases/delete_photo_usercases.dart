import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

class DeletePhotoCollectionMediaDetailUsecase
    implements UseCase<SignupResponse, DeletePhotoCollectionParams> {
  final CollectionMediaDetailRepository repository;
  DeletePhotoCollectionMediaDetailUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      DeletePhotoCollectionParams params) {
    return repository.onDeletePhoto(params, params.colleactionId);
  }
}
