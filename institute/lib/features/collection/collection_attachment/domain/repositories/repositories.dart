import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_attachment/data/models/add_attachment_response.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/usecases/delete_attachment_usercases.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/usecases/update_attachment_usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

abstract class CollectionAttachmentRepository {
  Future<Either<Failure, AddAttachmentResponse>> onUpdateAttachment(
      AddAttachmentCollectionParams params, int updateId);
  Future<Either<Failure, SignupResponse>> onDeleteAttachment(
      DeleteAttachmentCollectionParams params, int updateId);
}
