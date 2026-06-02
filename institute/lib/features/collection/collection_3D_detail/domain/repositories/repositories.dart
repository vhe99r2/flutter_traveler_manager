import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

abstract class CollectionThreeDimensionDetailRepository {
  Future<Either<Failure, AddPhotoResponse>> onUpdatePhoto(
      AddPhotoCollectionParams params, int updateId);
  Future<Either<Failure, SignupResponse>> onDeletePhoto(
      DeletePhotoCollectionParams params, int updateId);
}
