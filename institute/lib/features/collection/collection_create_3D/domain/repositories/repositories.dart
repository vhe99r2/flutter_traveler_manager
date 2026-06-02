import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

import '../../data/models/CreateThreeDImage/UploadImageForThreeDResponse.dart';
import '../../data/models/checkProgress/CheckTaksProgressResponse.dart';
import '../usecases/update_photo_usecases.dart';

abstract class CollectionCreateThreeDimensionRepository {
  Future<Either<Failure, UploadImageForThreeDResponse>> onUpdatePhoto(
      AddPhotoThreeDParams params);
  Future<Either<Failure, CheckTaskProgressResponse>> onGetTaskStatus(
      String params);
  Future<Either<Failure, SignupResponse>> onDeletePhoto(
      DeletePhotoCollectionParams params, int updateId);
}
