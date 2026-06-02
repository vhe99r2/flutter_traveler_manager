import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/saved_item/data/models/SavePhotoResponse.dart';
import '../../../../core/error/failures.dart';
import '../use_cases/get_save_photo_usecase.dart';


abstract class SavePhotoRepository {
  Future<Either<Failure, SavePhotoResponse>> getSavePhoto(GetSavePhotoParams params);
}