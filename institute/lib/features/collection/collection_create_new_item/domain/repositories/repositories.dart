import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/usecases/usecases.dart';

import '../../data/models/collectionDetail/Collection_detail_response.dart';
import '../usecases/update_usecases.dart';

abstract class CollectionCreateNewItemRepository {
  Future<Either<Failure, CollectionDetailResponse>> onSubmit(
      CreateNewCollectionParams params);
  Future<Either<Failure, CollectionDetailResponse>> onGetCollectionDetailId(
      int id);
  Future<Either<Failure, CollectionDetailResponse>> onUpdate(
      UpdateNewCollectionParams params);
}
