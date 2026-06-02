import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

import '../../data/models/Upload_three_d_response.dart';
import '../usecases/upload_three_d_usecases.dart';

abstract class CollectionThreeDimensionRepository {
  Future<Either<Failure, AddPhotoResponse>> onUpdatePhoto(
      AddPhotoCollectionParams params, int updateId);

  Future<Either<Failure, SignupResponse>> onDeletePhoto(
      DeletePhotoCollectionParams params, int updateId);
  Future<Either<Failure, UploadThreeDResponse>> onUpload3dObject(UploadThreeDimensionParams params);
}
