import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_set_of_items.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

import '../../data/models/collectionDetail/Collection_detail_response.dart';
import '../usecases/update_usecases.dart';
import '../usecases/upload_thumbnail_usecase.dart';

abstract class CollectionViewRepository {
  Future<Either<Failure, SignupResponse>> onSubmit(
      CreateCollectionParams params);
  Future<Either<Failure, CollectionDetailResponse>> onGetCollectionDetailId(
      int id);
  Future<Either<Failure, CollectionDetailResponse>> onUpdate(
      UpdateCollectionParams params);
  Future<Either<Failure, CollectionDetailResponse>> onChildCreate(
      CreateCollectionParams params);
  Future<Either<Failure, CollectionDetailResponse>> onChildUpdate(
      UpdateCollectionParams params);
  Future<Either<Failure, AddPhotoResponse>> onUpdatePhoto(
      AddPhotoCollectionParams params, int updateId);
  Future<Either<Failure, SignupResponse>> onDeletePhoto(
      DeletePhotoCollectionParams params, int updateId);
  Future<Either<Failure, SignupResponse>> onDeleteSetOfItemsPhoto(
      DeleteSetOfItemsPhotoParams params, int collectionId);
  Future<Either<Failure, SignupResponse>> onAddThumbnail(
      AddThumbnailCollectionParams params);
}
