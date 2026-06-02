import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/newData/OrganizationCollectionDocuments.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

class DeleteAttachmentCollectionUsecase
    implements UseCase<SignupResponse, DeleteAttachmentCollectionParams> {
  final CollectionAttachmentRepository repository;
  DeleteAttachmentCollectionUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      DeleteAttachmentCollectionParams params) {
    return repository.onDeleteAttachment(params, params.colleactionId);
  }
}

class DeleteAttachmentCollectionParams {
  final OrganizationCollectionDocuments file;
  final int colleactionId;
  DeleteAttachmentCollectionParams(
      {required this.colleactionId, required this.file});
}
