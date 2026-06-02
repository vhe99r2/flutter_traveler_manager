import 'package:dartz/dartz.dart';

import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

class DeleteSetOfItemsPhotoUsecase
    implements UseCase<SignupResponse, DeleteSetOfItemsPhotoParams> {
  final CollectionViewRepository repository;
  DeleteSetOfItemsPhotoUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      DeleteSetOfItemsPhotoParams params) {
    return repository.onDeleteSetOfItemsPhoto(params, params.collectionId);
  }
}

class DeleteSetOfItemsPhotoParams {
  final OrganizationCollectionImages file;
  final int collectionId;
  DeleteSetOfItemsPhotoParams(
      {required this.collectionId, required this.file});
}
