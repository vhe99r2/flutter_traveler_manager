import 'package:dartz/dartz.dart';

import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

class DeletePhotoCollectionViewUsecase
    implements UseCase<SignupResponse, DeletePhotoCollectionParams> {
  final CollectionViewRepository repository;
  DeletePhotoCollectionViewUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      DeletePhotoCollectionParams params) {
    return repository.onDeletePhoto(params, params.colleactionId);
  }
}

class DeletePhotoCollectionParams {
  final OrganizationCollectionImages file;
  final int colleactionId;
  DeletePhotoCollectionParams(
      {required this.colleactionId, required this.file});
}
